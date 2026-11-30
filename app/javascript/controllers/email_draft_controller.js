import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["button", "draft", "recipient", "copyLabel"]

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

    const button = event.currentTarget
    const originalText = this.copyLabelTarget.textContent
    const originalClasses = [...button.classList]

    this.copyLabelTarget.textContent = "Copying…"

    let copied = false
    try {
      await navigator.clipboard.writeText(draft.value)
      copied = true
    } catch (error) {
      copied = this.legacyCopy(draft.value)
    }

    this.applyFeedback(button, copied ? "Copied!" : "Copy failed", copied)

    clearTimeout(this.copyTimeout)
    this.copyTimeout = setTimeout(() => {
      this.copyLabelTarget.textContent = originalText
      button.className = originalClasses.join(" ")
    }, 2000)
  }

  applyFeedback(button, message, copied) {
    this.copyLabelTarget.textContent = message
    button.classList.remove("bg-white", "border-irish", "text-irish", "hover:bg-irish-lighter")
    button.classList.add(
      copied ? "bg-green-600" : "bg-amber-50",
      copied ? "text-white" : "text-amber-800",
      copied ? "border-green-600" : "border-amber-500"
    )
  }

  legacyCopy(text) {
    const textarea = document.createElement("textarea")
    textarea.value = text
    textarea.setAttribute("readonly", "")
    textarea.style.position = "fixed"
    textarea.style.top = "-9999px"
    document.body.appendChild(textarea)
    textarea.select()

    let copied = false
    try {
      copied = document.execCommand("copy")
    } catch (error) {
      copied = false
    }

    textarea.remove()
    return copied
  }

  disconnect() {
    clearTimeout(this.copyTimeout)
  }
}
