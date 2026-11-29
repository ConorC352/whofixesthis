import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["national", "councilField"]

  connect() {
    this.toggle()
  }

  toggle() {
    this.councilFieldTarget.style.opacity = this.nationalTarget.checked ? "0.4" : "1"
  }
}
