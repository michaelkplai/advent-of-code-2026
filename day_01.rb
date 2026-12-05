# frozen_string_literal: true
# typed: strict

require 'sorbet-runtime'

module Day01
  extend T::Sig

  TEST_INPUT = "57
57
55
57
76
78
57
45
43
78
43
76
43
78
57
45
57
76
43
43
76"

  INPUT = T.let(File.read('./inputs/day01.txt'), String)

  sig do
    params(input: String)
      .returns(Integer)
  end
  def self.part1(input)
    counter = T.let({}, T::Hash[String, Integer])
    ids = input.split("\n")
    ids.each do |id|
      counter[id] = (counter[id] || 0) + 1
    end

    counter.sort_by { |_, v| -v }
           .to_a
           .first(3)
           .map { |k, _| k }
           .reduce(1) { |product, id| product * id.to_i }
  end

  sig do
    params(input: String)
      .returns(Integer)
  end
  def self.part2(input)
    counter = T.let({}, T::Hash[String, Integer])
    ids = input.split("\n")
    ids.each do |id|
      counter[id] = (counter[id] || 0) + 1
    end

    counter.sort_by { |_, v| v }
           .to_a
           .first(3)
           .map { |k, _| k }
           .reduce(1) { |product, id| product * id.to_i }
  end

  sig { void }
  def self.solve
    puts Day01.part1(TEST_INPUT)
    puts Day01.part1(INPUT)
    puts Day01.part2(INPUT)
  end
end
