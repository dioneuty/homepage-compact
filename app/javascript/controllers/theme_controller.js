// 테마(다크/라이트): <html>의 dark 클래스와 localStorage "theme"
import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static values = {
    dark: Boolean
  }

  connect() {
    this.applyTheme(this.getStoredTheme())
  }

  toggle() {
    const isDark = document.documentElement.classList.contains("dark")
    const newTheme = isDark ? "light" : "dark"
    this.setTheme(newTheme)
  }

  getStoredTheme() {
    if (typeof localStorage === "undefined") return null
    return localStorage.getItem("theme")
  }

  getSystemPreference() {
    if (typeof window === "undefined" || !window.matchMedia) return "light"
    return window.matchMedia("(prefers-color-scheme: dark)").matches ? "dark" : "light"
  }

  applyTheme(theme) {
    const resolved = theme || this.getSystemPreference()
    if (resolved === "dark") {
      document.documentElement.classList.add("dark")
    } else {
      document.documentElement.classList.remove("dark")
    }
    localStorage.setItem("theme", resolved)
  }

  setTheme(theme) {
    this.applyTheme(theme)
  }
}
