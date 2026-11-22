import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["button", "draft", "recipient"]

  select(event) {
    const index = event.currentTarget.dataset.index

    this.buttonTargets.forEach((button) => {
      const active = button.dataset.index === index
      button.classList.toggle("bg-irish", active)
      button.classList.toggle("text-white", active)
      button.classList.toggle("bg-gray-100", !active)
      button.classList.toggle("text-gray-700", !active)
      button.setAttribute("aria-pressed", active ? "true" : "false")
    })

    this.draftTargets.forEach((draft) => {
      draft.classList.toggle("hidden", draft.dataset.index !== index)
    })

    this.recipientTargets.forEach((recipient) => {
      recipient.classList.toggle("hidden", recipient.dataset.index !== index)
    })
  }
}
