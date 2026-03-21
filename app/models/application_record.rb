# 앱 전역 모델의 공통 추상 기반 클래스(Rails 7+ primary_abstract_class)
class ApplicationRecord < ActiveRecord::Base
  primary_abstract_class
end
