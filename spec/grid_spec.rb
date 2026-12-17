# frozen_string_literal: true

require_relative '../lib/game'
require_relative '../lib/game/grid'
require_relative '../lib/game/player'

RSpec.describe Grid do
  describe '#setup' do
    subject(:grid) { described_class.new }

    it 'labels every cell in a 3x3 grid' do
      unlabelled_grid = Array.new(3) { Array.new(3) }
      labelled_grid = grid.setup(unlabelled_grid)
      proper_grid = [[1, 2, 3], [4, 5, 6], [7, 8, 9]]

      expect(labelled_grid).to eq proper_grid
    end
  end
end
