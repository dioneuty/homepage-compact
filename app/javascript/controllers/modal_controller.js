// 범용 모달: 표시/숨김, 오버레이 클릭·Escape로 닫기
import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["container", "overlay", "dialog"]

  connect() {
    // removeEventListener에 동일 함수 참조가 필요
    this.close = this.close.bind(this)
  }

  open() {
    this.containerTarget.classList.remove("hidden")
    document.body.style.overflow = "hidden"
    document.addEventListener("keydown", this.close)
    this.dialogTarget.focus()
  }

  close(event) {
    // 키보드는 Escape일 때만 닫기
    if (event?.type === "keydown" && event?.key !== "Escape") return
    this.containerTarget.classList.add("hidden")
    document.body.style.overflow = ""
    document.removeEventListener("keydown", this.close)
  }

  // 오버레이 자체를 클릭했을 때만 닫기(다이얼로그 내부 클릭은 무시)
  closeOnOverlayClick(event) {
    if (event.target === this.overlayTarget) {
      this.close()
    }
  }
}
