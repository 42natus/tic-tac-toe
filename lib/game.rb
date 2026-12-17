# frozen_string_literal: true

require_relative 'game/grid'
require_relative 'game/player'
require_relative 'game/drawable'
require_relative 'game/strikable'

# This class controls gameplay over one or more rounds.
class Game
  def initialize(grid = Grid.new, player_x = Player.new('X'), player_o = Player.new('O'))
    @grid = grid
    @player_x = player_x
    @player_o = player_o
    @rounds = 0
  end

  def setup(player_x, player_o)
    puts '--- TIC TAC TOE ---'

    puts "\nWho's gonna be X? (X goes first)"
    player_x.name = gets.chomp

    puts "\nWho's gonna be O?"
    player_o.name = gets.chomp

    puts "\nHow many rounds d'you wanna play?"
    @rounds = gets.to_i
  end

  def play_round(player_x, player_o, grid)
    grid.display

    until grid.gameover?
      player_x.play(grid)

      grid.display

      break if grid.gameover?

      player_o.play(grid)

      grid.display
    end
  end

  def round_results
    print 'RESULT: '
    if @grid.draw?
      puts 'The game\'s a tie!'
    else
      @grid.announce_winner(@player_x, @player_o)
    end

    sleep 1
  end

  def game_results
    puts "#{@player_x.name} has #{@player_x.points} points"

    puts "#{@player_o.name} has #{@player_o.points} points"

    winner = @player_x.points > @player_o.points ? @player_x : @player_o

    puts "\n#{winner.name} wins!!!"
  end

  def play
    setup(@player_x, @player_o)

    return if @rounds.zero?

    @rounds.times do |round|
      puts "\n#################\nROUND #{round + 1}"

      @grid.reset if round.positive?

      play_round(@player_x, @player_o, @grid)

      round_results
    end

    puts "\n--- GAME OVER ---\n\n"

    game_results
  end
end
