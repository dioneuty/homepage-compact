import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["container", "overlay", "dialog", "iframe"]

  connect() {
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
    if (event?.type === "keydown" && event?.key !== "Escape") return
    this.containerTarget.classList.add("hidden")
    document.body.style.overflow = ""
    document.removeEventListener("keydown", this.close)
    if (this.hasIframeTarget) {
      this.iframeTarget.src = ""
    }
  }

  closeOnOverlayClick(event) {
    if (event.target === this.overlayTarget) {
      this.close()
    }
  }
}
