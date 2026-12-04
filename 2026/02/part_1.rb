require_relative("../../lib/support")

EXAMPLE_RESULT = 16
PATTERN = "roygbv"

class Solution
  attr_reader :input

  def initialize(input:)
    @input = input
  end

  def result
    cursor = 0

    input
      .strip
      .chars
      .reduce(0) do |dist, char|
        next_cursor = PATTERN.index(char)

        if next_cursor == cursor
          dist += PATTERN.length
        elsif next_cursor < cursor
          dist += PATTERN.length - cursor + next_cursor
        else
          dist += next_cursor - cursor
        end

        cursor = next_cursor
        dist
      end
  end
end

solve example: EXAMPLE_RESULT do |input|
  Solution.new(input:).result
end
