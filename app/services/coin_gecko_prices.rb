# CoinGecko 공개 API — coins/markets 1회로 KRW·24h·7일 스파크라인
# 429 대응: 재시도 1회, 마지막 성공 결과 stale 캐시 폴백, 캐시 TTL로 호출 빈도 감소
require "net/http"
require "uri"
require "json"

class CoinGeckoPrices
  BASE = "https://api.coingecko.com/api/v3"
  CACHE_KEY = "coin_gecko/markets_sparkline_v2"
  # 무료 API 한도 완화: 짧은 주기로 반복 호출하지 않도록 여유 있게 둠
  CACHE_TTL = 5.minutes
  STALE_CACHE_KEY = "coin_gecko/markets_last_good_v1"
  STALE_TTL = 24.hours

  COINS = [
    { id: "bitcoin", name: "비트코인", symbol: "BTC" },
    { id: "ethereum", name: "이더리움", symbol: "ETH" },
    { id: "ripple", name: "엑스알피", symbol: "XRP" },
    { id: "solana", name: "솔라나", symbol: "SOL" },
    { id: "dogecoin", name: "도지코인", symbol: "DOGE" },
    { id: "cardano", name: "카르다노", symbol: "ADA" },
    { id: "avalanche-2", name: "아발란체", symbol: "AVAX" },
    { id: "polkadot", name: "폴카닷", symbol: "DOT" },
    { id: "tron", name: "트론", symbol: "TRX" },
    { id: "chainlink", name: "체인링크", symbol: "LINK" }
  ].freeze

  class << self
    def fetch_rows
      fetch_rows_with_metadata[:rows]
    end

    # @return [Hash] :rows — Array<Hash>, :from_stale — API 실패 시 마지막 성공 캐시 사용 여부
    def fetch_rows_with_metadata
      rows = Rails.cache.fetch(CACHE_KEY, expires_in: CACHE_TTL) do
        fetch_from_api_with_retry
      end
      Rails.cache.write(STALE_CACHE_KEY, rows, expires_in: STALE_TTL) if rows.is_a?(Array) && rows.any?

      { rows: rows, from_stale: false }
    rescue StandardError => e
      Rails.logger.warn("[CoinGeckoPrices] #{e.class}: #{e.message}")
      stale = Rails.cache.read(STALE_CACHE_KEY)
      if stale.is_a?(Array) && stale.any?
        { rows: stale, from_stale: true }
      else
        { rows: [], from_stale: false }
      end
    end

    # 테스트용: coins/markets 배열(JSON 파싱 결과) → 행 배열
    def rows_from_markets_array(data)
      return [] unless data.is_a?(Array)

      by_id = data.index_by { |c| c["id"] }
      COINS.filter_map { |meta| build_row_from_market(meta, by_id[meta[:id]]) }
    end

    private

    def fetch_from_api_with_retry
      fetch_from_api
    rescue RuntimeError => e
      raise unless e.message.include?("429")

      sleep(2)
      fetch_from_api
    end

    def fetch_from_api
      ids = COINS.map { |c| c[:id] }.join(",")
      uri = URI("#{BASE}/coins/markets")
      uri.query = URI.encode_www_form(
        vs_currency: "krw",
        ids: ids,
        order: "market_cap_desc",
        per_page: COINS.size,
        page: 1,
        sparkline: true,
        price_change_percentage: "24h"
      )

      http = Net::HTTP.new(uri.host, uri.port)
      http.use_ssl = true
      http.open_timeout = 10
      http.read_timeout = 15

      request = Net::HTTP::Get.new(uri)
      request["Accept"] = "application/json"

      response = http.request(request)

      raise "CoinGecko rate limit (429)" if response.code == "429"
      raise "CoinGecko HTTP #{response.code}" unless response.is_a?(Net::HTTPSuccess)

      data = JSON.parse(response.body)
      rows_from_markets_array(data)
    end

    def build_row_from_market(meta, m)
      return nil if m.blank? || !m.is_a?(Hash)

      krw = m["current_price"]
      return nil if krw.nil?

      spark = m.dig("sparkline_in_7d", "price")
      sparkline = spark.is_a?(Array) ? spark : []

      {
        id: meta[:id],
        name: meta[:name],
        symbol: meta[:symbol],
        krw: krw,
        krw_24h_change: m["price_change_percentage_24h"],
        sparkline: sparkline
      }
    end
  end
end
