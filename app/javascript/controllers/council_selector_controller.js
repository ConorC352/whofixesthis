import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  submit() {
    if (!this.element.value) return

    const form = this.element.form
    if (form && form.checkValidity()) {
      form.requestSubmit()
    }
  }
}
