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

  describe '#play' do
    subject(:player_o) { described_class.new('O') }

    let(:grid) { instance_double(Grid) }

    let(:cell) { 5 }

    let(:mark) { player_o.instance_variable_get(:@mark) }

    context 'when user input is valid' do
      before do
        allow(grid).to receive(:update).with(cell, mark)
        # rubocop:disable RSpec/SubjectStub
        allow(player_o).to receive(:print)
        allow(player_o).to receive(:verify_input).and_return(cell)
        allow(player_o).to receive(:puts)
        # rubocop:enable RSpec/SubjectStub
      end

      it 'calls #update on grid' do
        player_o.play(grid)
        expect(grid).to have_received(:update).with(cell, mark)
      end
    end

    context 'when user input is invalid once then valid' do
      before do
        allow(grid).to receive(:update).with(cell, mark)
        # rubocop:disable RSpec/SubjectStub
        allow(player_o).to receive(:print)
        allow(player_o).to receive(:verify_input).and_return(nil, cell)
        allow(player_o).to receive(:puts)
        # rubocop:enable RSpec/SubjectStub
      end

      it 'completes the loop once and calls #verify_input twice' do
        player_o.play(grid)
        expect(player_o).to have_received(:verify_input).twice # rubocop:disable RSpec/SubjectStub
      end

      it 'calls #update on grid once' do
        mark = player_o.instance_variable_get(:@mark)
        player_o.play(grid)
        expect(grid).to have_received(:update).with(cell, mark).once
      end
    end

    context 'when user input is invalid twice then valid' do
      before do
        allow(grid).to receive(:update).with(cell, mark)
        # rubocop:disable RSpec/SubjectStub
        allow(player_o).to receive(:print)
        allow(player_o).to receive(:verify_input).and_return(nil, nil, cell)
        allow(player_o).to receive(:puts)
        # rubocop:enable RSpec/SubjectStub
      end

      it 'completes the loop twice and calls #verify_input thrice' do
        player_o.play(grid)
        expect(player_o).to have_received(:verify_input).exactly(3).times # rubocop:disable RSpec/SubjectStub
      end

      it 'calls #update on grid once' do
        mark = player_o.instance_variable_get(:@mark)
        player_o.play(grid)
        expect(grid).to have_received(:update).with(cell, mark).once
      end
    end
  end

  describe '#won' do
    subject(:player_x) { described_class.new('X') }

    it 'increments player\'s own points' do
      expect { player_x.won }.to change(player_x, :points).by(1)
    end

    it 'returns player\'s win message' do
      player_x.name = 'Test Player'
      expect(player_x.won).to eq('Test Player won!')
    end
  end
end
