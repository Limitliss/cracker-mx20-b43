require 'minitest/autorun'
require_relative '../../lending/catalog'

class CatalogChecksumTest < Minitest::Test
  def test_accepts_valid_isbn_with_leftmost_weight_one
    assert Catalog.checksum?('9780306406157'.freeze)
    assert Catalog.checksum?('9780140328721'.freeze)
  end

  def test_rejects_invalid_check_digit_including_reversed_weight_false_positive
    refute Catalog.checksum?('9780306406158'.freeze)
    refute Catalog.checksum?('9780306406159'.freeze)
  end

  def test_zero_check_digit
    assert Catalog.checksum?('9780000000040'.freeze)
  end
end
