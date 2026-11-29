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
    this.element.querySelectorAll("[data-trend-chart-period]").forEach(button => {
      button.classList.toggle("bg-white", button === event.currentTarget)
      button.classList.toggle("shadow", button === event.currentTarget)
      button.classList.toggle("text-irish", button === event.currentTarget)
      button.classList.toggle("text-gray-500", button !== event.currentTarget)
    })
    this.currentWeeks = parseInt(event.currentTarget.dataset.trendChartPeriod, 10)
    this.refreshChart()
  }

  changeCounty() {
    this.refreshChart()
  }

  refreshChart() {
    const county = this.countyTarget.value
    const series = county === "national"
      ? this.nationalSeriesValue
      : (this.countySeriesValue[county] || [])
    this.buildChart(series, this.currentWeeks)
  }

  buildChart(series, weeks) {
    const sliced = series.map(s => ({ ...s, data: s.data.slice(-weeks) }))
    const maxValue = sliced.reduce((max, s) =>
      s.data.reduce((m, point) => Math.max(m, Number(point.y) || 0), max), 0)
    const tickAmount = maxValue <= 5 ? Math.max(maxValue, 1) : 5
    const yMax = maxValue <= 5 ? Math.max(maxValue, 1) : Math.ceil(maxValue / tickAmount) * tickAmount
    const opts = {
      series: sliced,
      chart: { type: "area", height: 320, toolbar: { show: false }, animations: { enabled: true, speed: 400 }, fontFamily: "inherit" },
      dataLabels: { enabled: false },
      stroke: { curve: "smooth", width: 2 },
      fill: { type: "gradient", gradient: { shadeIntensity: 1, inverseColors: false, opacityFrom: 0.35, opacityTo: 0.02, stops: [0, 90] } },
      xaxis: { type: "datetime", labels: { datetimeUTC: false, format: "dd MMM" }, axisBorder: { show: false }, axisTicks: { show: false } },
      yaxis: {
        min: 0,
        max: yMax,
        tickAmount,
        forceNiceScale: false,
        decimalsInFloat: 0,
        labels: { formatter: value => Math.round(value).toLocaleString() }
      },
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
