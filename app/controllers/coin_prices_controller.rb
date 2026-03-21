class CoinPricesController < ApplicationController
  def index
    meta = CoinGeckoPrices.fetch_rows_with_metadata
    @rows = meta[:rows]
    @from_stale_cache = meta[:from_stale]
    @fetch_failed = @rows.empty?
  end
end
