import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static values = {
    agencyId: Number
  }

  call(event) {
    event.preventDefault()
    const phone = event.currentTarget.closest('[data-controller="agency-card"]').querySelector('a[href^="tel:"]')
    if (phone) phone.click()
  }

  email(event) {
    event.preventDefault()
    const email = event.currentTarget.closest('[data-controller="agency-card"]').querySelector('a[href^="mailto:"]')
    if (email) email.click()
  }
}
