import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["status"]
  static values = { text: String }

  async copy(event) {
    event.preventDefault()

    let copied = false
    if (navigator.clipboard?.writeText) {
      try {
        await navigator.clipboard.writeText(this.textValue)
        copied = true
      } catch (error) {
        copied = this.legacyCopy(this.textValue)
      }
    } else {
      copied = this.legacyCopy(this.textValue)
    }

    this.announce(copied ? "Copied" : "Select and copy manually")
  }

  legacyCopy(text) {
    const textarea = document.createElement("textarea")
    textarea.value = text
    textarea.setAttribute("readonly", "")
    textarea.style.position = "fixed"
    textarea.style.top = "-9999px"
    document.body.appendChild(textarea)
    textarea.select()

    let copied = false
    try {
      copied = document.execCommand("copy")
    } catch (error) {
      copied = false
    }

    textarea.remove()
    return copied
  }

  announce(message) {
    if (!this.hasStatusTarget) return

    this.statusTarget.classList.remove("hidden")
    this.statusTarget.textContent = message
    clearTimeout(this.statusTimeout)
    this.statusTimeout = setTimeout(() => {
      this.statusTarget.textContent = ""
      this.statusTarget.classList.add("hidden")
    }, 2000)
  }

  disconnect() {
    clearTimeout(this.statusTimeout)
  }
}
