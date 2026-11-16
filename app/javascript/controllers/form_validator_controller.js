import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  submit(event) {
    if (!this.element.checkValidity()) {
      event.preventDefault()
      return
    }
  }

  validateEmail(event) {
    const email = event.target.value
    const isValid = /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)
    event.target.classList.toggle('border-red-500', !isValid)
  }

  validatePhone(event) {
    const phone = event.target.value
    const isValid = /^[\d\s\-\+\(\)]+$/.test(phone)
    event.target.classList.toggle('border-red-500', !isValid)
  }
}
