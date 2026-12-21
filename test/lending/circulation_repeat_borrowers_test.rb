require 'minitest/autorun'
require_relative '../../lending/circulation'

class CirculationRepeatBorrowersTest < Minitest::Test
  def test_includes_exactly_two_loans_once_in_ascending_order
    log = [9, 3, 9, 7, 3, 9, 1].freeze
    assert_equal [3, 9], Circulation.repeat_borrowers(log)
    assert_equal [9, 3, 9, 7, 3, 9, 1], log
  end

  def test_threshold_and_empty_log
    assert_equal [4], Circulation.repeat_borrowers([4, 4])
    assert_equal [], Circulation.repeat_borrowers([4])
    assert_equal [], Circulation.repeat_borrowers([])
  end
end
