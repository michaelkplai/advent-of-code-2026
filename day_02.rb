# frozen_string_literal: true
# typed: strict

require 'sorbet-runtime'

test_input = 'obbvb'
test_input_2 = 'vrvbvg' # rubocop:disable Naming/VariableNumber

INPUT = T.let(File.read('./inputs/day02.txt'), String)

PATTERN = %w[r o y g b v].freeze
COLOR_TO_INDEX = T.let(Hash[PATTERN.collect.with_index { |color, index| [color, index] }], T::Hash[String, Integer])

module Day02
  extend T::Sig

  sig do
    params(input: String)
      .returns(Integer)
  end
  def self.part1(input)
    # distance_map = T.let({}, T::Hash[[String, String], Integer])
    # PATTERN.each_with_index do |start|
    #   PATTERN.each_with_index do |end|
    #     distance_map[[start, end]]
    #   end
    # end

    current_index = 0
    total = 0

    input.split(//).each do |instruction|
      next_index = T.must(COLOR_TO_INDEX[instruction])
      distance = if next_index > current_index
                   next_index - current_index
                 elsif next_index == current_index
                   PATTERN.length
                 else
                   PATTERN.length - current_index + next_index
                 end

      current_index = next_index
      total += distance
    end

    total
  end

  sig do
    params(input: String)
      .returns(Integer)
  end
  def self.part2(input)
    instructions = input.split(//)
    instruction_index_counter = instructions.map { |instruction| T.must(COLOR_TO_INDEX[instruction]) }.tally

    current_index = 0
    total = 0

    instructions.length.times do
      PATTERN.length.downto(1).each do |distance|
        next_index = (current_index + distance) % PATTERN.length
        next if instruction_index_counter[next_index].nil? || T.must(instruction_index_counter[next_index]) <= 0

        instruction_index_counter[next_index] = T.must(instruction_index_counter[next_index]) - 1
        current_index = next_index
        total += distance
        break
      end
    end

    total
  end
end

puts Day02.part1(test_input)
puts Day02.part1(INPUT)
puts Day02.part2(test_input_2)
puts Day02.part2(INPUT)
