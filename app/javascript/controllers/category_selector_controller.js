import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static values = {
    categoryId: Number
  }

  select(event) {
    event.preventDefault()
    const form = document.createElement('form')
    form.method = 'GET'
    form.action = window.location.pathname + "?category_id=" + this.categoryIdValue
    document.body.appendChild(form)
    form.submit()
  }
}
