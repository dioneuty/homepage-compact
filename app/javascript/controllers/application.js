// Stimulus 루트: Application 인스턴스 생성·전역 노출
import { Application } from "@hotwired/stimulus"

const application = Application.start()

// 개발 시 디버그 로그(필요 시 true)
application.debug = false
window.Stimulus   = application

export { application }
