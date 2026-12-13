require 'rails_helper'

# This isn't meant to have real specs.  Just high level descriptions of upcoming work
RSpec.feature 'Project' do
  describe 'roadmap' do
    pending 'version_0.1 En Passante, Castling, etc..'
    pending 'version_0.1 basic chess app QOL pass'
    pending 'version_0.1 Basic chess app design pass'
    pending 'version_0.1 Complete basic chess app'
    pending 'version_0.2 craft pieces'
    pending 'version_0.2 manual matchmaking by showing players level'
    pending 'version_0.2 normal chess mode'
    pending 'version_0.2 detect checkmate in normal mode'
    pending 'version_0.3 Earn Promotions'
    pending 'version_0.4 Equipment'
    pending 'version_0.5 Power Cards'
    pending 'version_0.6 Seasons'
    pending 'version_0.x replays'
    pending 'version_0.x Art Improvements'
    pending 'version_0.x Themed Chess Sets'
    pending 'version_0.x auto matchmaking'
  end

  describe 'BUG:' do
    it 'sometimes logs users out' do
      skip('find how to reproduce')
      # is it a timeout thing?
      # Is it only a development thing?
    end

    it 'Errant Knight' do
      skip('bug')
      # Submitted a move without a destination, intended to be f1e3. Opening move
      # got expected error
      # clicked destination , submit.  Knight dissapears, now the other player's turn
    end

    it 'Brittle Check' do
      skip('bug')
      # Game gets into CHECK
      # move a piece, but dont move out of check
      # Game says not in CHECK, but king is still checked in fact
    end
  end

  it 'performance pass' do
    skip('put performance ideas in comments below')
    # always watch for n+1 and unnecessary DB Calls
    # add `strict_loading` to everything that makes sense(maybe every single controller global var)

    # perhaps save renders chessboard to db
    # @game.current_board or something
    # Server calculates once and serves it to each page view
    # Currently, it is recalculated for each page view

    # I think using json to store ID's is bad.  It prevents rails's auto caching features.
    # I could probably set up some auto caching, but rails would do it easily if I used rails relations
    # @game.peices.first.position = g3 ?
    # @game.pieces.where(position: 'a3') ?
    # Then @game.pieces can be cached
    # game.rb:25 is causing a million individual DB calls.  And other spots are bad, too

    # also need to make the rendering itself quicker
    # Instead of pre-rendering each piece's possible moves, maybe turbo with server calls
    # GET game/1/pieces/2/moves and render the results?
    #  More server calls vs 1 call with big response.
    #  This would make things more lightweight.  watchers would get smaller responses. Host wouldn't get guests' moves
    #  But it would be more server calls.  better performance, maybe, at higher server costs
    #  If needed, do the math on that trade off
  end

  it 'address TODOs' do
    skip('convert TODOs into specs')
  end

  # Stub specs just have a one line skip() method
  it 'build out specs' do
    skip('convert stub specs into real specs')
  end

  pending 'logs errors'
  # errors should all be logged.  Maybe to the db')
  # So I can make sure the app isn't erroring all the time
  # some top level rescue, I guess

  it 'gameplay outline' do
    skip('See Notes in project_spec')
  end

  it 'links' do
    skip('a place to store links for research. Maybe move to README?')
    # https://en.wikipedia.org/wiki/Chess_symbols_in_Unicode
    # https://en.wikipedia.org/wiki/Algebraic_notation_(chess)
    # https://www.reddit.com/r/chess/comments/he6tmj/here_are_30_alternative_chess_pieces_as/
  end

  it 'refresh page after navigating away' do
    skip('todo')
    # https://codepen.io/calebnance/full/nXPaKN
    # https://webdeasy.de/en/javascript-tab-change/
    # refresh page whn navigating back IF it wasn't your turn
    # watch for infinite loops
  end

  it '3d view' do
    skip('todo')
    # https://jdan.github.io/isomer/
    # https://jdan.github.io/isomer/playground/
    # var Point  = Isomer.Point;
    # var Path   = Isomer.Path;
    # var Shape  = Isomer.Shape;
    # var Vector = Isomer.Vector;
    # var Color  = Isomer.Color;

    # var iso = new Isomer(document.getElementById("canvas"));

    # var tan = new Color(160, 60, 50);
    # var brown = new Color(210, 180, 140);
    # var black = new Color(0,0,0);
    # var white = new Color(128,128,128);

    # iso.add(Shape.Prism(Point.ORIGIN, 8, 8, 1), brown);

    # for (let i = 0; i < 8; i=i+2) {
    # for (let j = 0; j < 8; j=j+1) {
    #     iso.add(new Path([
    #       Point((j%2+i), j, 1),
    #       Point((j%2+i+1), j, 1),
    #      Point((j%2+i+1), j+1, 1),
    #       Point((j%2+i), j+1, 1)
    #     ]), tan);
    # }
    # }

    # for (let i = 0; i < 8; i=i+1) {
    #   iso.add(Shape.Pyramid(Point(i, 0, 1)).scale(Point(i+0.5,0.5,1), 0.5, 0.5, 1), black);
    #   iso.add(Shape.Pyramid(Point(i, 1, 1)).scale(Point(i+0.5,1.5,1), 0.5, 0.5, 0.5), black);
    # }

    # for (let i = 0; i < 8; i=i+1) {
    #   iso.add(Shape.Pyramid(Point(i, 7, 1)).scale(Point(i+0.5,7.5,1), 0.5, 0.5, 1), white);
    #   iso.add(Shape.Pyramid(Point(i, 6, 1)).scale(Point(i+0.5,6.5,1), 0.5, 0.5, 0.5), white);
    # }
  end

  # Piece card
  # - Just the pieces
  # - name, move
  # - not exposed to the player
  #   = The player just thinks of "pieces", not piece cards
  #   = just a code contrivance
  # - pieces that survive a match get promoted
  #   = 4 or five promotions to gain
  #   = but named for military ranks
  #     + Front row(pawns) is enlisted ranks
  #     + Back row is officer ranks
  #   = promoted pieces can equip things
  #     + higher rank can equip more
  # - piece that get captured get knocked back to lowest rank
  #   = they don't downgrade, though
  # - Upgrade a piece's level with upgrade points
  #   = Bishop to Archbishop, etc..
  #   = maybe call this something other than upgrade
  #     + transmute, pledge service....
  #   = theme the pieces to be angel or demon
  #     + bishop becomes Archbishop or Cult Leader
  #     + functions the same?  subtly different? Just cosmetic?
  #   = Upgraded pieces have a one time use ability
  #     + see 9/11 playnotes below
  #     + after using their ability, they "downgrade" to the lvl 1 version
  #       - this is just for the rest of the game, the PieceCard is still upgraded for the next game
  #       - mostly this is so the players can tell the piece downgraded and knows what movements to expect
  #       - in a physical game, upgraded pieces have a marker under them
  #   = level 2 only for now.  level 3 later, if at all
  # - promoting and upgrading are two different things
  #
  #
  #  Equipment Card
  # - Makes pieces stronger
  # - Attaches to a piece?  Equipment!
  # - Armor makes a piece take two hits to kill
  # - Boots make it move faster
  # - earn cards by capturing pieces with equipment equipped
  #   = Could "fake" this if needed: pick up COMMON equipment from unequipped pieces
  #   = use upgrade points to level it up, COMMON, RARE, EPIC, etc..
  #
  # Power/bonus card
  # - affect the rules of the game
  # - limited number of turns
  # - armor is boosted
  # - pacman torus movement mode
  # - etc...
  #

  # 9/11 play session
  # 'Hmm' button
  # highlight piece that just moved
  # Don't capture pieces, get resources from the pieces. craft with the resources
  # or captured pieces

  # on a win, pieces that didnt get captured upgrade.  So they can equip better/more equipment
  # Crafting pieces changes the piece behavior. Upgrading pieces changes their equipment capacity
  # "Equipment sets" set bonuses and a name change for all the set pieces
  # Maybe only combining with pawns can upgrade things
  #   like rook + 3 pawns = garrison
  #     rook + 1 upgraded pawn = garrison
  # So I want to capture lots of pawns, but since captured pawns get knocked to level 1,
  #           the other player wants to protect them
  # Maybe upgrade multiple time
  #    Garrison + 6 pawns = fortress
  # But you ALWAYS have 2 "rook-like" pieces (rook class with garrison specialization class)
  #   This solves the insane placement problem of how to place all the pieces when many have
  #         different starting positions
  # V1 is JUST pawns to craft.  later versions could be bishop + queen, etc...
  # So DONT allocate pieces to capturing player
  #   Instead, captured pawns becomes "upgrade points" or "captured pawns", but they are just an
  #          integer on a user account
  #     user.pawn_points
  #  Now we basically have an "upgrade store" where you spend pawn points to upgrade pieces

  # perhaps a level 2 bishop (archbisop) can move sideways once, switching colors and
  #         becoming a bishop for the rest of the game
  # focus on single use abilities that downgrade a level 2 piece to its level 1 version
  #  (level 1 is normal chess pieces)
  #  Maybe level 3 can do the move twice or do a bigger move once (xcom like AP, basically)
  #
  #
  # Live game with Keith:
  # Rook - Garrison (spawns pawn on death)
  # Knight - 3-1 L movement ONCE (or it has a squire, meaning it can move a pawn along with it ONCE)
  # Bishop - Archbishop (Switch colors ONCE)
  # Queen - teleport via sacrifice ONCE
  # King - It can move 2 Orthogonal ONCE (not diagonal)

  # The one time use abilities seems good
  # "You can use it to set up a strike or get out of a jam"
  # "the move is crazy, but we are left with a normal chess situation after"
  # The special move is something you keep in reserve for the right moment
  # These pieces feel pretty good for now
  # A garrison that makes it to the back row can spawn a pawn and upgrade it to queen!

  # 9/17 Live game with Cris
  # We prefer Banneret moving with a pawn(their squire)
  # Maybe the Emperor gets 2 HP instead of more movement?
end
