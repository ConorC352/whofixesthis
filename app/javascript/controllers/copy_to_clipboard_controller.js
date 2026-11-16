import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  copy(event) {
    event.preventDefault()
    const text = this.element.textContent
    navigator.clipboard.writeText(text).then(() => {
      const originalText = this.element.textContent
      this.element.textContent = 'Copied!'
      setTimeout(() => {
        this.element.textContent = originalText
      }, 2000)
    })
  }
}
