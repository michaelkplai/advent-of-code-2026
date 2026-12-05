# frozen_string_literal: true
# typed: strict

require 'sorbet-runtime'

module Day04
  extend T::Sig

  TEST_INPUT = 'rgbrgbrgbr
?rv
o??v???y
??bg?v??
??b?????
???'

  INPUT = T.let(File.read('./inputs/day04.txt'), String)

  sig { params(barcode: String, pattern: String).returns(T::Boolean) }
  def self.valid_pattern?(barcode, pattern)
    pattern_array = pattern.split(//)

    barcode.each_char.with_index do |char, index|
      next if char == '?'

      pattern_index = index % pattern_array.length
      pattern_value = T.must(pattern_array[pattern_index])

      if pattern_value == '?'
        pattern_array[pattern_index] = char
      elsif char != pattern_value
        return false
      end
    end

    true
  end

  sig { params(barcode: String).returns(Integer) }
  def self.part1_helper(barcode)
    n = barcode.length

    (1...n).each do |pattern_length|
      pattern = T.must(barcode.slice(0, pattern_length))
      return pattern_length if valid_pattern?(barcode, pattern)
    end

    n
  end

  sig do
    params(input: String)
      .returns(Integer)
  end
  def self.part1(input)
    input.split("\n").map do |barcode|
      part1_helper(barcode)
    end.reduce(:+)
  end

  sig do
    params(input: String)
      .returns(Integer)
  end
  def self.part2(input)
    barcode = input.gsub("\n", '')
    part1_helper(barcode)
  end

  sig { void }
  def self.solve
    puts part1(TEST_INPUT)
    puts part1(INPUT)
    puts part2(TEST_INPUT)
    puts part2(INPUT)
  end
end

Day04.solve
