# frozen_string_literal: true

require_relative '../lib/game'
require_relative '../lib/game/grid'
require_relative '../lib/game/player'

RSpec.describe Game do
  describe '#play_round' do
    subject(:game_round) { described_class.new }

    let(:grid) { instance_double(Grid) }

    let(:player_x) { instance_double(Player) }

    let(:player_o) { instance_double(Player) }

    context 'when gameover? is false once' do
      before do
        allow(grid).to receive(:gameover?).and_return(false, true)
        allow(grid).to receive(:display)
        allow(player_x).to receive(:play).with(grid)
      end

      it 'calls #play on player_x once' do
        game_round.play_round(player_x, player_o, grid)
        expect(player_x).to have_received(:play).with(grid).once
      end
    end

    context 'when gameover? is false twice' do
      before do
        allow(grid).to receive(:gameover?).and_return(false, false, true)
        allow(grid).to receive(:display)
        allow(player_x).to receive(:play).with(grid)
        allow(player_o).to receive(:play).with(grid)

        game_round.play_round(player_x, player_o, grid)
      end

      it 'calls #play on player_x once' do
        expect(player_x).to have_received(:play).with(grid).once
      end

      it 'calls #play on player_o once' do
        expect(player_o).to have_received(:play).with(grid).once
      end
    end
  end
end
