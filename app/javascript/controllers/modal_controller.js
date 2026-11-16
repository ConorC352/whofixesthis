import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  toggle(event) {
    if (event.key === 'Escape') {
      this.element.classList.remove('show')
    }
  }

  show() {
    this.element.classList.add('show')
  }

  hide() {
    this.element.classList.remove('show')
  }
}
