import { Controller } from "@hotwired/stimulus"

const COLORS = ["#169b62", "#0d5c3a", "#2196F3", "#FF9800", "#9C27B0", "#795548", "#E91E63", "#00BCD4"]

export default class extends Controller {
  static targets = ["chart", "county"]
  static values  = { nationalSeries: Array, countySeries: Object }

  connect() {
    if (typeof ApexCharts === "undefined") return
    this.currentWeeks = 8
    this.chart = null
    this.buildChart(this.nationalSeriesValue, this.currentWeeks)
  }

  disconnect() {
    this.chart?.destroy()
    this.chart = null
  }

  changePeriod(event) {
    document.querySelectorAll("[data-trend-chart-period]").forEach(b => {
      b.classList.toggle("bg-white",   b === event.currentTarget)
      b.classList.toggle("shadow",     b === event.currentTarget)
      b.classList.toggle("text-irish", b === event.currentTarget)
      b.classList.toggle("text-gray-500", b !== event.currentTarget)
    })
    this.currentWeeks = parseInt(event.currentTarget.dataset.trendChartPeriod)
    this.refreshChart()
  }

  changeCounty() {
    this.refreshChart()
  }

  refreshChart() {
    const county = this.countyTarget.value
    const series = county === "national"
      ? this.nationalSeriesValue
      : (this.countySeriesValue[county] || this.nationalSeriesValue)
    this.buildChart(series, this.currentWeeks)
  }

  buildChart(series, weeks) {
    const sliced = series.map(s => ({ ...s, data: s.data.slice(-weeks) }))
    const opts = {
      series: sliced,
      chart: { type: "area", height: 320, toolbar: { show: false }, animations: { enabled: true, speed: 400 }, fontFamily: "inherit" },
      dataLabels: { enabled: false },
      stroke: { curve: "smooth", width: 2 },
      fill: { type: "gradient", gradient: { shadeIntensity: 1, inverseColors: false, opacityFrom: 0.35, opacityTo: 0.02, stops: [0, 90] } },
      xaxis: { type: "datetime", labels: { datetimeUTC: false, format: "dd MMM" }, axisBorder: { show: false }, axisTicks: { show: false } },
      yaxis: { labels: { formatter: v => Math.round(v) }, title: { text: "Lookups", style: { color: "#9ca3af", fontWeight: 400 } } },
      tooltip: { x: { format: "dd MMM 'yy" }, shared: true, intersect: false },
      legend: { position: "top", horizontalAlign: "left" },
      colors: COLORS,
      grid: { borderColor: "#f1f5f9", strokeDashArray: 4 }
    }

    if (this.chart) {
      this.chart.updateOptions(opts, true)
    } else {
      this.chart = new ApexCharts(this.chartTarget, opts)
      this.chart.render()
    }
  }
}
