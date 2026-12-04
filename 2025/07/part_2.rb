require_relative('../../lib/support')
require 'matrix'

EXAMPLE_RESULT = 40

class Solution
  attr_reader :grid, :width, :paths

  def initialize(input:)
    @grid = input.gsub("\n", '')
    @width = input.split.first.size
    @paths = 1
  end

  def result
    walk_grid(pos: start, dir: [0, 1])
    paths
  end

  private

  def start
    @start ||= grid.chars.each_with_index do |char, i|
      return i if char == 'S'
    end
  end

  def walk_grid(pos:, dir:)
    grid[pos] = '|' if grid[pos] == '.'
    step = pos + dir[1] * width + dir[0]

    case grid[step]
    when '.'
      walk_grid(pos: step, dir:)
    when '^'
      @paths += 1

      left = (step % width).zero? ? nil : step - 1
      right = ((step + 1) % width).zero? ? nil : step + 1

      walk_grid(pos: left, dir:)
      walk_grid(pos: right, dir:)
    end
  end
end

solve example: EXAMPLE_RESULT do |input|
  Solution.new(input:).result
end
