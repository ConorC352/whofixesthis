import { application } from "./application"
import { eagerLoadControllersFrom } from "@hotwired/stimulus-loading"
import CountyMapController from "./county_map_controller"
import TrendChartController from "./trend_chart_controller"

eagerLoadControllersFrom("controllers", application)

application.register("county-map", CountyMapController)
application.register("trend-chart", TrendChartController)
