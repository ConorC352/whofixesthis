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

  async copy(event) {
    const draft = this.draftTargets.find(draft => !draft.classList.contains("hidden"))
    if (!draft) return

    await navigator.clipboard.writeText(draft.value)

    const button = event.currentTarget
    const originalHtml = button.innerHTML
    const originalClasses = [...button.classList]

    button.textContent = "Copied!"
    button.classList.remove("bg-white", "border-irish", "text-irish", "hover:bg-irish-lighter")
    button.classList.add("bg-green-600", "text-white", "border-green-600")

    setTimeout(() => {
      button.innerHTML = originalHtml
      button.classList.remove("bg-green-600", "text-white", "border-green-600")
      originalClasses.forEach(className => button.classList.add(className))
    }, 2000)
  }
}
