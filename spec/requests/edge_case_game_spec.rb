require 'rails_helper'
require './spec/requests/requests_helper'

# last 2 moves are to capture the king
# Can remove them detecting checkmate works
MOVES = %w[
  d2d4 e7e6 e2e3 f8b4 g2g3 f7f5 c2c3
].freeze

RSpec.describe 'Check' do
  # Game gets into CHECK
  # move a piece, but dont move out of check
  # Game says not in CHECK, but king is still checked in fact
  let!(:guest) { create(:user) }
  let!(:host) { create(:user) }
  let!(:game) { create(:game, host:, guest:) }

  before do
    display(game) if VERBOSE
    MOVES[0..3].each do |move|
      game.reload
      move_piece_request(game, move)
      display(game) if VERBOSE
    end
  end

  it 'sets check' do
    expect(game.reload.check).to be(true)
  end

  it 'maintains check on stupid move' do
    game.reload
    move_piece_request(game, MOVES[4])
    display(game) if VERBOSE
    expect(game.reload.check).to be(true)
  end

  it 'removes check' do
    MOVES[5..6].each do |move|
      game.reload
      move_piece_request(game, move)
      display(game) if VERBOSE
    end
    expect(game.reload.check).to be(false)
  end
end
