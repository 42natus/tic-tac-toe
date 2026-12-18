# frozen_string_literal: true

# This is the blueprint for both of the game players.
class Player
  attr_accessor :name, :points

  def initialize(mark)
    @mark = mark
    @points = 0
  end

  def user_input
    print "#{name} marks "

    gets.to_i
  end

  def verify_input(cell, grid)
    cell unless grid.marked?(cell) || !(1..9).include?(cell)
  end

  def play(grid)
    loop do
      cell = verify_input(user_input, grid)

      if cell
        grid.update(cell, @mark)
        break
      end

      puts 'Invalid spot. Try again!'
    end
  end

  def won
    self.points += 1
    "#{name} won!"
  end
end
