// 홈페이지 너비·폰트: localStorage(siteSettings) + CSS 변수(--site-max-width, --site-font-family)
import { Controller } from "@hotwired/stimulus"

const STORAGE_KEY = "siteSettings"

const WIDTH_MAP = {
  narrow: "48rem",
  medium: "64rem",
  wide: "80rem",
  full: "100%"
}

const FONT_MAP = {
  system: {
    css: 'system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif'
  },
  noto_sans_kr: {
    css: '"Noto Sans KR", system-ui, sans-serif',
    href: "https://fonts.googleapis.com/css2?family=Noto+Sans+KR:wght@400;500;700&display=swap"
  },
  pretendard: {
    css: '"Pretendard Variable", Pretendard, system-ui, sans-serif',
    href: "https://cdn.jsdelivr.net/gh/orioncactus/pretendard@v1.3.9/dist/web/variable/pretendardvariable-dynamic-subset.min.css"
  }
}

const DEFAULTS = { layoutWidth: "wide", fontFamily: "system" }

export default class extends Controller {
  static targets = ["widthSelect", "fontSelect"]

  connect() {
    const { layoutWidth, fontFamily } = this.readStored()
    if (this.hasWidthSelectTarget) this.widthSelectTarget.value = layoutWidth
    if (this.hasFontSelectTarget) this.fontSelectTarget.value = fontFamily
    this.applyAll(layoutWidth, fontFamily)
  }

  readStored() {
    try {
      const raw = localStorage.getItem(STORAGE_KEY)
      if (!raw) return { ...DEFAULTS }
      const o = JSON.parse(raw)
      const layoutWidth = WIDTH_MAP[o.layoutWidth] ? o.layoutWidth : DEFAULTS.layoutWidth
      const fontFamily = FONT_MAP[o.fontFamily] ? o.fontFamily : DEFAULTS.fontFamily
      return { layoutWidth, fontFamily }
    } catch {
      return { ...DEFAULTS }
    }
  }

  persist(layoutWidth, fontFamily) {
    localStorage.setItem(STORAGE_KEY, JSON.stringify({ layoutWidth, fontFamily }))
  }

  applyAll(layoutWidth, fontFamily) {
    const w = WIDTH_MAP[layoutWidth] || WIDTH_MAP[DEFAULTS.layoutWidth]
    const font = FONT_MAP[fontFamily] || FONT_MAP[DEFAULTS.fontFamily]
    document.documentElement.style.setProperty("--site-max-width", w)
    document.documentElement.style.setProperty("--site-font-family", font.css)
    this.syncFontStylesheet(fontFamily)
  }

  syncFontStylesheet(fontFamily) {
    const existing = document.querySelector('link[data-site-font-link="1"]')
    if (existing) {
      existing.remove()
    }
    const entry = FONT_MAP[fontFamily]
    if (entry && entry.href) {
      const link = document.createElement("link")
      link.rel = "stylesheet"
      link.href = entry.href
      link.setAttribute("data-site-font-link", "1")
      document.head.appendChild(link)
    }
  }

  onWidthChange() {
    const layoutWidth = this.widthSelectTarget.value
    const fontFamily = this.hasFontSelectTarget ? this.fontSelectTarget.value : this.readStored().fontFamily
    this.persist(layoutWidth, fontFamily)
    this.applyAll(layoutWidth, fontFamily)
  }

  onFontChange() {
    const fontFamily = this.fontSelectTarget.value
    const layoutWidth = this.hasWidthSelectTarget ? this.widthSelectTarget.value : this.readStored().layoutWidth
    this.persist(layoutWidth, fontFamily)
    this.applyAll(layoutWidth, fontFamily)
  }
}
