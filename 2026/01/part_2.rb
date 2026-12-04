require_relative("../../lib/support")

EXAMPLE_RESULT = 193_050

class Solution
  attr_reader :input

  def initialize(input:)
    @input = input
  end

  def result
    input
      .lines
      .map(&:strip)
      .group_by(&:to_s)
      .sort_by { |k, v| v.count }
      .take(3)
      .map(&:first)
      .map(&:to_i)
      .reduce(&:*)
  end
end

solve example: EXAMPLE_RESULT do |input|
  Solution.new(input:).result
end
