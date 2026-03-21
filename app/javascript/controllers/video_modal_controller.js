// YouTube 임베드 모달: 트리거의 video-id로 iframe src 설정
import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["container", "overlay", "dialog", "iframe"]

  connect() {
    // removeEventListener에 동일 함수 참조가 필요
    this.close = this.close.bind(this)
  }

  openWithVideo(event) {
    const videoId = event.currentTarget.dataset.videoId
    if (videoId && this.hasIframeTarget) {
      this.iframeTarget.src = `https://www.youtube.com/embed/${videoId}?autoplay=1`
    }
    this.open()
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
    if (this.hasIframeTarget) {
      // src 비우기로 배경 재생·오디오 중단
      this.iframeTarget.src = ""
    }
  }

  // 오버레이 자체를 클릭했을 때만 닫기
  closeOnOverlayClick(event) {
    if (event.target === this.overlayTarget) {
      this.close()
    }
  }
}
