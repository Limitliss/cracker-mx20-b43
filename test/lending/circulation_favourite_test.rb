require 'minitest/autorun'
require_relative '../../lending/circulation'

class CirculationFavouriteTest < Minitest::Test
  def test_ties_choose_the_smallest_numeric_book_id
    assert_equal [2, 2], Circulation.favourite([10, 2, 10, 2])
    assert_equal [2, 2], Circulation.favourite([2, 10, 2, 10])
    assert_equal [0, 1], Circulation.favourite([8, 0, 3])
  end

  def test_frequency_takes_priority_without_mutating_the_log
    log = [2, 10, 10].freeze
    assert_equal [10, 2], Circulation.favourite(log)
    assert_equal [2, 10, 10], log
  end

  def test_empty_and_single_book_logs
    assert_nil Circulation.favourite([])
    assert_equal [7, 1], Circulation.favourite([7])
  end
end
