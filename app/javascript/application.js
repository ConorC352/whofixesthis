import { Application } from "@hotwired/stimulus"
import CouncilSelectorController from "./controllers/council_selector_controller"
import EmailDraftController from "./controllers/email_draft_controller"
import CopyToClipboardController from "./controllers/copy_to_clipboard_controller"

const application = Application.start()
application.register("council-selector", CouncilSelectorController)
application.register("email-draft", EmailDraftController)
application.register("copy-to-clipboard", CopyToClipboardController)

export { application }
