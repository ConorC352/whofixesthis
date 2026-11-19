import { application } from "./application"
import { eagerLoadControllersFrom } from "@hotwired/stimulus-loading"
import CountyMapController from "./county_map_controller"
import TrendChartController from "./trend_chart_controller"

// Explicit imports ensure ESBuild includes new controllers in the bundle.
// eagerLoadControllersFrom handles the rest; Stimulus ignores double registration.
application.register("county-map", CountyMapController)
application.register("trend-chart", TrendChartController)

eagerLoadControllersFrom("controllers", application)
