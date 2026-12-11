import { Application } from "@hotwired/stimulus"
import CouncilSelectorController from "./controllers/council_selector_controller"
import EmailDraftController from "./controllers/email_draft_controller"
import CopyToClipboardController from "./controllers/copy_to_clipboard_controller"
import CountyMapController from "./controllers/county_map_controller"
import TrendChartController from "./controllers/trend_chart_controller"
import AgencyFormController from "./controllers/agency_form_controller"
import LocationPickerController from "./controllers/location_picker_controller"
import GroupedLocationController from "./controllers/grouped_location_controller"

const application = Application.start()
application.register("council-selector", CouncilSelectorController)
application.register("email-draft", EmailDraftController)
application.register("copy-to-clipboard", CopyToClipboardController)
application.register("county-map", CountyMapController)
application.register("trend-chart", TrendChartController)
application.register("agency-form", AgencyFormController)
application.register("location-picker", LocationPickerController)
application.register("grouped-location", GroupedLocationController)

export { application }
