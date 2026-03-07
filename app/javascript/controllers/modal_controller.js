import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["container", "overlay", "dialog"]

  connect() {
    this.close = this.close.bind(this)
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
  }

  closeOnOverlayClick(event) {
    if (event.target === this.overlayTarget) {
      this.close()
    }
  }
}
