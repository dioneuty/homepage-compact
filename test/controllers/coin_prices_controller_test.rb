require "test_helper"

class CoinPricesControllerTest < ActionDispatch::IntegrationTest
  test "index returns success" do
    get coin_prices_url
    assert_response :success
  end
end
