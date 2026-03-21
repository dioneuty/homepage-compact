require "test_helper"

class CoinGeckoPricesTest < ActiveSupport::TestCase
  test "rows_from_markets_array maps sparkline and 24h" do
    data = [
      {
        "id" => "bitcoin",
        "current_price" => 100_000_000,
        "price_change_percentage_24h" => 1.5,
        "sparkline_in_7d" => { "price" => [ 90.0, 95.0, 100.0 ] }
      }
    ]
    rows = CoinGeckoPrices.rows_from_markets_array(data)
    assert_equal 1, rows.size
    row = rows.first
    assert_equal "bitcoin", row[:id]
    assert_equal "비트코인", row[:name]
    assert_equal "BTC", row[:symbol]
    assert_equal 100_000_000, row[:krw]
    assert_in_delta 1.5, row[:krw_24h_change]
    assert_equal [ 90.0, 95.0, 100.0 ], row[:sparkline]
  end

  test "rows_from_markets_array skips missing ids" do
    data = [
      { "id" => "bitcoin", "current_price" => 1, "sparkline_in_7d" => { "price" => [ 1, 2 ] } }
    ]
    rows = CoinGeckoPrices.rows_from_markets_array(data)
    assert_equal 1, rows.size
  end

  test "rows_from_markets_array returns empty for invalid input" do
    assert_empty CoinGeckoPrices.rows_from_markets_array(nil)
    assert_empty CoinGeckoPrices.rows_from_markets_array({})
  end
end
