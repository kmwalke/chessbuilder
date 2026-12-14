class Game < ApplicationRecord
  GUEST = 'Guest'.freeze
  HOST  = 'Host'.freeze

  belongs_to :host, class_name: 'User'
  belongs_to :guest, class_name: 'User'
  belongs_to :current_player, class_name: 'User'
  belongs_to :winner, class_name: 'User', optional: true

  has_many :pieces, dependent: :destroy
  has_many :move_logs, dependent: :destroy

  after_create :setup_board

  def board_width
    8
  end

  def board_height
    8
  end

  def name
    "#{host.name} VS #{guest.name} - #{created_at.to_fs(:long_ordinal)}"
  end

  def name_and_status(player)
    status = ''
    if guest == player || host == player
      status = 'Lost - ' if winner
      status = 'Won - ' if winner == player
    end
    status + name
  end

  # TODO: expand testing of this.  Its going to get complicated
  # TODO: watch for readability/complication/maintainability/performance
  # TODO: CPU Intensive.  Each viewer puts CPU strain on server.
  #       Add DB/RAM caching of valid_moves if this becomes a problem, so this is calculate once and fetch answer
  #       @valid_moves[piece] = [list of moves]
  #       rendering the board in _game.html.erb runs this
  def valid_moves(piece)
    moves = []
    rules = piece.move_vectors.union(piece.attack_vectors)
    rules = rules.union(piece.start_vectors) unless piece.has_moved?
    rules.each do |move_vector|
      moves = moves.union(calc_move_positions(piece, move_vector))
    end
    if check
      # check mode
      # filter out moves that wouldn't remove check
      # IF moves.count is 0, that's checkmate
      # This sounds sooooo unperformant
      # maybe add a "removes check" flag to each move above? That would prevent double looping
    end
    moves.sort
  end

  def take_turn
    raise ErrorMessages::GAME[:game_over] if winner

    update(current_player_id: non_current_player_id)
  end

  def non_current_player
    [guest, host].detect { |i| i.id == non_current_player_id }
  end

  def current_player_title
    return 'Host' if current_player == host

    'Guest'
  end

  private

  def non_current_player_id
    [host_id, guest_id].difference([current_player_id])[0]
  end

  # TODO: Refactor for readability, including submethods
  def calc_move_positions(piece, move_vector)
    valid_moves  = []
    (1..move_vector['distance']).each do |distance|
      next if distance > board_height || distance > board_width

      new_x, new_y = calc_new_position(move_vector, distance, piece)
      break unless within_board?(new_x, new_y)

      new_position = algebraic_notation(new_x, new_y)
      break if space_occupied_by_friendly?(piece, new_position)
      break if pawn_like_attack?(piece, move_vector, new_position)

      valid_moves << new_position
      break if space_occupied_by_enemy?(piece, new_position)
    end
    valid_moves
  end

  def calc_new_position(move_vector, distance, piece)
    position = xy_notation(piece.position)

    [
      position[:x] + (move_vector['x'] * distance),
      position[:y].send(direction(piece.player), move_vector['y'] * distance)
    ]
  end

  def within_board?(pos_x, pos_y)
    pos_x.positive? && pos_y.positive? &&
      pos_x <= board_width && pos_y <= board_height
  end

  def space_occupied_by_friendly?(piece, move_position)
    !pieces.find { |new_piece| new_piece.position == move_position && new_piece.player == piece.player }.nil?
  end

  def space_occupied_by_enemy?(piece, move_position)
    !pieces.find { |new_piece| new_piece.position == move_position && new_piece.player != piece.player }.nil?
  end

  def direction(player)
    return :- if player == Game::GUEST

    :+
  end

  def pawn_like_attack?(piece, move_vector, new_position)
    piece.attack_vectors.any? &&
      (space_occupied_by_enemy?(piece, new_position) ^
        (
          piece.attack_vectors.include?(move_vector) &&
            piece.move_vectors.exclude?(move_vector)
        ))
  end

  def setup_board
    place_host_pieces
    place_guest_pieces
  end

  def place_host_pieces
    host.deck.piece_cards.each do |card|
      card.start_positions.each do |start_position|
        next if pieces.where(position: start_position).any?

        Piece.create(piece_card: card, player: Game::HOST, game: self, position: start_position)
        break
      end
    end
  end

  def place_guest_pieces
    guest.deck.piece_cards.each do |card|
      card.start_positions.each do |start_position|
        start_position = convert_position_to_guest(start_position)
        next if pieces.where(position: start_position).any?

        Piece.create(piece_card: card, player: Game::GUEST, game: self, position: start_position)
        break
      end
    end

    save
  end

  def convert_position_to_guest(position)
    "#{position[0]}#{(board_height + 1) - position[1].to_i}"
  end
end
