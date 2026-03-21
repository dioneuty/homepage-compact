# Rails 기본 메일러. 현재 앱에서 발송 기능은 미사용(from·레이아웃은 placeholder).
class ApplicationMailer < ActionMailer::Base
  default from: "from@example.com"
  layout "mailer"
end
