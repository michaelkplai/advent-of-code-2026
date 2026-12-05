# frozen_string_literal: true
# typed: strict

require 'sorbet-runtime'

module Day03
  extend T::Sig

  TEST_INPUT = '#.#.#
.....
#.#.#
.....
#.#.#'

  TEST_INPUT_2 = '..#....
....#..
.#....#
...#...
#....#.
..#....
....#..'

  INPUT = T.let(File.read('./inputs/day03.txt'), String)

  sig { params(input: String).returns(T::Array[T::Array[T::Boolean]]) }
  def self.parse_input(input)
    input.split("\n").map do |line|
      line
        .split(//)
        .map { |char| char == '#' }
    end
  end

  sig do
    params(input: String)
      .returns(Integer)
  end
  def self.part1(input)
    grid = parse_input(input)
    n = grid.length

    total = 0

    (0...n).each do |top_y|
      (0...n).each do |left_x|
        next unless T.must(grid[top_y])[left_x]

        (left_x + 1...n).each do |right_x|
          next unless T.must(grid[top_y])[right_x]

          length = right_x - left_x
          bottom_y = top_y + length

          next unless bottom_y < n
          next if !T.must(grid[bottom_y])[left_x] || !T.must(grid[bottom_y])[right_x]

          total += 1
        end
      end
    end

    total
  end

  sig do
    params(input: String)
      .returns(Integer)
  end
  def self.part2(input)
    grid = parse_input(input)
    n = grid.length

    total = 0

    (0...n).each do |lower_y|
      (0...n).each do |left_x|
        next unless T.must(grid[lower_y])[left_x]

        (left_x + 1...n).each do |right_x|
          lower_y.downto(0).each do |upper_y|
            next unless T.must(grid[upper_y])[right_x]

            distance_y = lower_y - upper_y
            distance_x = right_x - left_x

            candidate_1_y = upper_y + distance_x
            candidate_1_x = right_x + distance_y

            candidate_2_y = lower_y + distance_x
            candidate_2_x = left_x + distance_y

            is_candidate_1_tree = !grid[candidate_1_y].nil? && T.must(grid[candidate_1_y])[candidate_1_x]
            is_candidate_2_tree = !grid[candidate_2_y].nil? && T.must(grid[candidate_2_y])[candidate_2_x]

            total += 1 if is_candidate_1_tree && is_candidate_2_tree
          end
        end
      end
    end

    total
  end

  sig { void }
  def self.solve
    puts part1(TEST_INPUT)
    puts part1(INPUT)
    puts part2(TEST_INPUT_2)
    puts part2(INPUT)
  end
end

Day03.solve
