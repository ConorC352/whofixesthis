import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["select", "county", "council"]

  change() {
    const option = this.selectTarget.selectedOptions[0]
    if (!option || !option.value) return

    this.countyTarget.value = option.dataset.county || ""
    this.councilTarget.value = option.dataset.councilId || ""
    this.element.requestSubmit()
  }
}
