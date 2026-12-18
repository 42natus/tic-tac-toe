# frozen_string_literal: true

require_relative '../lib/game'
require_relative '../lib/game/grid'
require_relative '../lib/game/player'

RSpec.describe Player do
  describe '#verify_input' do
    subject(:player_x) { described_class.new('X') }

    let(:grid) { instance_double(Grid) }

    context 'when given valid input as cell argument' do
      before do
        allow(grid).to receive(:marked?).and_return(false)
      end

      it 'returns valid input' do
        valid_cell = 3
        verified_input = player_x.verify_input(valid_cell, grid)
        expect(verified_input).to eq(3)
      end
    end

    context 'when given invalid input as cell argument' do
      before do
        allow(grid).to receive(:marked?).and_return(true)
      end

      it 'returns nil' do
        valid_cell = 5
        verified_input = player_x.verify_input(valid_cell, grid)
        expect(verified_input).to be_nil
      end
    end
  end
end
