# CoinGecko 기반 코인 시세 표시(읽기 전용). 뷰에서 스테일 캐시·API 실패 여부 표시에 사용.
class CoinPricesController < ApplicationController
  def index
    meta = CoinGeckoPrices.fetch_rows_with_metadata
    @rows = meta[:rows]
    # API 장애/429 등으로 직전 성공 결과(stale)를 쓴 경우 true
    @from_stale_cache = meta[:from_stale]
    # 최초 호출 포함, 표시할 행이 없으면 true(뷰에서 안내)
    @fetch_failed = @rows.empty?
  end
end
