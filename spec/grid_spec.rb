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
      gameplay_grid = [['x', 2, 3], %w[o x o], [7, 8, 'x']]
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
      gameplay = [['x', 2, 3], %w[o x o], [7, 8, 9]]
      marked_cells = [1, 4, 5, 6]
      update_game.instance_variable_set(:@grid, gameplay)
      update_game.instance_variable_set(:@marked, marked_cells)
    end

    it 'marks cell on grid with player\'s mark' do
      update_game.update(7, 'x')

      grid = update_game.instance_variable_get(:@grid)
      post_update_grid = [['x', 2, 3], %w[o x o], ['x', 8, 9]]

      expect(grid).to eq post_update_grid
    end

    it 'adds marked cell to list of marked cells' do
      update_game.update(3, 'x')

      marked = update_game.instance_variable_get(:@marked)
      expect(marked).to include(3)
    end
  end

  describe '#marked?' do
    subject(:marked_game) { described_class.new }

    before do
      gameplay = [['o', 2, 'x'], ['o', 5, 'x'], [7, 8, 9]]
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
end
