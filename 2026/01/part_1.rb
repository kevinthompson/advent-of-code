require_relative("../../lib/support")

EXAMPLE_RESULT = 186_276

class Solution
  attr_reader :input

  def initialize(input:)
    @input = input
  end

  def result
    p input
        .lines
        .map(&:strip)
        .group_by(&:to_s)
        .sort_by { |k, v| v.count }
        .reverse
        .take(3)
        .map(&:first)
        .map(&:to_i)
        .reduce(&:*)
  end
end

solve example: EXAMPLE_RESULT do |input|
  Solution.new(input:).result
end
