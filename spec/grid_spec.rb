# frozen_string_literal: true

require_relative '../lib/game'
require_relative '../lib/game/grid'
require_relative '../lib/game/player'

RSpec.describe Grid do
  describe '#setup' do
    subject(:setup_grid) { described_class.new }

    it 'labels every cell in a 3x3 grid' do
      unlabelled_grid = Array.new(3) { Array.new(3) }
      labelled_grid = setup_grid.setup(unlabelled_grid)
      proper_grid = [[1, 2, 3], [4, 5, 6], [7, 8, 9]]

      expect(labelled_grid).to eq proper_grid
    end
  end

  describe '#reset' do
    subject(:reset_grid) { described_class.new }

    let(:relabelled_grid) { [[1, 2, 3], [4, 5, 6], [7, 8, 9]] }

    it 'relabels all cells in the grid' do
      gameplay_grid = [['X', 2, 3], %w[O X O], [7, 8, 'X']]
      reset_grid.instance_variable_set(:@grid, gameplay_grid)

      reset_grid.reset

      grid = reset_grid.instance_variable_get(:@grid)

      expect(grid).to eq(relabelled_grid)
    end

    it 'empties out the record of marked cells' do
      filled_cells = [1, 4, 5, 6, 9]
      reset_grid.instance_variable_set(:@marked, filled_cells)

      reset_grid.reset

      marked = reset_grid.instance_variable_get(:@marked)

      expect(marked).to be_empty
    end
  end

  describe '#update' do
    subject(:update_game) { described_class.new }

    before do
      gameplay = [['X', 2, 3], %w[O X O], [7, 8, 9]]
      marked_cells = [1, 4, 5, 6]
      update_game.instance_variable_set(:@grid, gameplay)
      update_game.instance_variable_set(:@marked, marked_cells)
    end

    it 'marks cell on grid with player\'s mark' do
      update_game.update(7, 'X')

      grid = update_game.instance_variable_get(:@grid)
      post_update_grid = [['X', 2, 3], %w[O X O], ['X', 8, 9]]

      expect(grid).to eq post_update_grid
    end

    it 'adds marked cell to list of marked cells' do
      update_game.update(3, 'X')

      marked = update_game.instance_variable_get(:@marked)
      expect(marked).to include(3)
    end
  end

  describe '#marked?' do
    subject(:marked_game) { described_class.new }

    before do
      gameplay = [['O', 2, 'X'], ['O', 5, 'X'], [7, 8, 9]]
      marked_cells = [1, 3, 4, 6]
      marked_game.instance_variable_set(:@grid, gameplay)
      marked_game.instance_variable_set(:@marked, marked_cells)
    end

    it 'confirms that a cell has been marked' do
      expect(marked_game.marked?(3)).to be true
    end

    it 'confirms that a cell hasn\'t been marked' do
      expect(marked_game.marked?(7)).to be false
    end
  end

  describe '#coordinates' do
    subject(:coordinates_game) { described_class.new }

    it 'returns a cell\'s location (row, col) in the 3x3 grid' do
      cell_nine = 9
      actual = [2, 2]
      computed = coordinates_game.coordinates(cell_nine)
      expect(computed).to eq actual
    end
  end

  describe '#draw?' do
    subject(:draw_grid) { described_class.new }

    context 'when all cells are marked but no winner' do
      it 'returns true' do
        gameplay_draw = [%w[X X O], %w[O O X], %w[X X O]]
        marked_cells = [2, 5, 8, 9, 6, 3, 7, 4, 1]
        draw_grid.instance_variable_set(:@grid, gameplay_draw)
        draw_grid.instance_variable_set(:@marked, marked_cells)
        expect(draw_grid.draw?).to be true
      end
    end

    context 'when all cells are marked and a player\'s won' do
      it 'returns false' do
        gameplay_x_won = [%w[X X X], %w[O O X], %w[X O O]]
        marked_cells = [1, 4, 2, 5, 7, 8, 6, 9, 3]
        draw_grid.instance_variable_set(:@grid, gameplay_x_won)
        draw_grid.instance_variable_set(:@marked, marked_cells)
        expect(draw_grid.draw?).to be false
      end
    end

    context 'when there are empty cells but a player\'s won' do
      it 'returns false' do
        gameplay_o_won = [['X', 'X', 3], %w[O O O], ['X', 8, 9]]
        marked_cells = [1, 4, 2, 5, 7, 6]
        draw_grid.instance_variable_set(:@grid, gameplay_o_won)
        draw_grid.instance_variable_set(:@marked, marked_cells)
        expect(draw_grid.draw?).to be false
      end
    end

    context 'when there are empty cells and no winner' do
      it 'returns false' do
        gameplay_midgame = [['X', 2, 'X'], [4, 'X', 'O'], ['O', 8, 9]]
        marked_cells = [1, 6, 5, 7, 3]
        draw_grid.instance_variable_set(:@grid, gameplay_midgame)
        draw_grid.instance_variable_set(:@marked, marked_cells)
        expect(draw_grid.draw?).to be false
      end
    end
  end

  describe '#strikable?' do
    subject(:strikable_grid) { described_class.new }

    context 'when there\'s a horizontal strike' do
      it 'returns true' do
        gameplay_horizontal = [%w[X X X], %w[O O X], %w[X O O]]
        strikable_grid.instance_variable_set(:@grid, gameplay_horizontal)
        expect(strikable_grid.strikable?).to be true
      end
    end

    context 'when there\'s a vertical strike' do
      it 'returns true' do
        gameplay_vertical = [['O', 'X', 3], %w[O X X], %w[O O X]]
        strikable_grid.instance_variable_set(:@grid, gameplay_vertical)
        expect(strikable_grid.strikable?).to be true
      end
    end

    context 'when there\'s a diagonal strike' do
      it 'returns true' do
        gameplay_diagonal = [['X', 2, 3], [4, 'X', 'O'], [7, 'O', 'X']]
        strikable_grid.instance_variable_set(:@grid, gameplay_diagonal)
        expect(strikable_grid.strikable?).to be true
      end
    end

    context 'when there\'s no strike' do
      it 'returns false' do
        gameplay_no_strike = [%w[X X O], %w[O O X], %w[X X O]]
        strikable_grid.instance_variable_set(:@grid, gameplay_no_strike)
        expect(strikable_grid.strikable?).to be false
      end
    end
  end

  describe '#gameover?' do
    subject(:gameover_grid) { described_class.new }

    context 'when game over' do
      it 'returns true' do
        game_end = [['X', 2, 3], [4, 'X', 'O'], [7, 'O', 'X']]
        gameover_grid.instance_variable_set(:@grid, game_end)
        expect(gameover_grid.gameover?).to be true
      end
    end

    context 'when game not over' do
      it 'returns false' do
        mid_game = [['X', 2, 3], [4, 'X', 'O'], [7, 'O', 9]]
        gameover_grid.instance_variable_set(:@grid, mid_game)
        expect(gameover_grid.gameover?).to be false
      end
    end
  end

  describe '#announce_winner' do
    subject(:winner_grid) { described_class.new }

    let(:player_x) { instance_double(Player) }

    let(:player_o) { instance_double(Player) }

    context 'when player_x wins' do
      before do
        allow(winner_grid).to receive(:puts) # rubocop:disable RSpec/SubjectStub
        allow(player_x).to receive(:won)
      end

      it 'calls #won on player_x' do
        game_x_wins = [['X', 2, 3], [4, 'X', 'O'], [7, 'O', 'X']]
        winner_grid.instance_variable_set(:@grid, game_x_wins)
        winner_grid.announce_winner(player_x, player_o)
        expect(player_x).to have_received(:won)
      end
    end

    context 'when player_o wins' do
      before do
        allow(winner_grid).to receive(:puts) # rubocop:disable RSpec/SubjectStub
        allow(player_o).to receive(:won)
      end

      it 'calls #won on player_o' do
        game_o_wins = [['O', 'X', 3], %w[O X X], %w[O O X]]
        winner_grid.instance_variable_set(:@grid, game_o_wins)
        winner_grid.announce_winner(player_x, player_o)
        expect(player_o).to have_received(:won)
      end
    end
  end
end
