# frozen_string_literal: true
# typed: strict

require 'sorbet-runtime'

module Day02
  extend T::Sig

  TEST_INPUT = 'obbvb'
  TEST_INPUT_2 = 'vrvbvg'

  INPUT = T.let(File.read('./inputs/day02.txt'), String)

  PATTERN = %w[r o y g b v].freeze
  COLOR_TO_INDEX = T.let(Hash[PATTERN.collect.with_index { |color, index| [color, index] }], T::Hash[String, Integer])

  sig do
    params(input: String)
      .returns(Integer)
  end
  def self.part1(input)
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

  sig { void }
  def self.solve
    puts part1(Day02::TEST_INPUT)
    puts part1(Day02::INPUT)
    puts part2(Day02::TEST_INPUT_2)
    puts part2(Day02::INPUT)
  end
end

Day02.solve
