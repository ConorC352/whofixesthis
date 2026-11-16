import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  connect() {
    this.element.classList.add('fade-in')
  }

  fadeOut(event) {
    if (event.detail.newBody) {
      event.detail.newBody.querySelectorAll('[data-controller="fade-in"]').forEach(el => {
        el.classList.add('fade-in')
      })
    }
  }
}
