# frozen_string_literal: true

require "application_system_test_case"

class HomeTest < ApplicationSystemTestCase
  test "홈 랜딩이 표시된다" do
    visit root_url
    assert_selector "h1", text: "Home Compact"
  end
end
