import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["map", "placeholder", "detail", "countyName", "countyTotal", "issues", "reportLink"]
  static values  = { stats: Object, geojsonUrl: String, reportBasePath: String }

  connect() {
    if (typeof L === "undefined" || this.mapTarget._leaflet_id) return
    this.selectedCounty = null
    this.selectedLayer  = null
    this.initMap()
  }

  disconnect() {
    this.map?.remove()
    this.map = null
  }

  initMap() {
    this.map = L.map(this.mapTarget, {
      center: [53.1, -8.1], zoom: 7, minZoom: 6, maxZoom: 10,
      maxBounds: [[50.5, -11.5], [55.6, -5.0]], maxBoundsViscosity: 0.8,
      zoomControl: true, scrollWheelZoom: false
    })

    L.tileLayer("https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png", {
      attribution: "© <a href='https://openstreetmap.org'>OpenStreetMap</a> contributors",
      maxZoom: 10
    }).addTo(this.map)

    const hoverOverlay    = L.geoJSON(null, { style: () => ({ weight: 2.5, color: "#169b62", fill: false }) })
    const selectedOverlay = L.geoJSON(null, { style: () => ({ weight: 3,   color: "#0d5c3a", fill: false }) })

    fetch(this.geojsonUrlValue)
      .then(r => r.json())
      .then(data => {
        const geojsonLayer = L.geoJSON(data, {
          style: f => ({ fillColor: this.getColor(this.normalise(f.properties)), weight: 1, color: "white", fillOpacity: 0.85 }),
          onEachFeature: (feature, layer) => {
            const name = this.normalise(feature.properties)
            layer.on({
              mouseover: () => {
                if (layer !== this.selectedLayer) { hoverOverlay.clearLayers(); hoverOverlay.addData(feature) }
                if (!this.selectedCounty) this.showCounty(name)
              },
              mouseout: () => {
                hoverOverlay.clearLayers()
                if (!this.selectedCounty) this.resetPanel()
              },
              click: () => {
                hoverOverlay.clearLayers()
                this.selectedLayer  = layer
                this.selectedCounty = name
                selectedOverlay.clearLayers(); selectedOverlay.addData(feature)
                this.showCounty(name)
              }
            })
          }
        }).addTo(this.map)

        hoverOverlay.addTo(this.map)
        selectedOverlay.addTo(this.map)
        this.map.fitBounds(geojsonLayer.getBounds(), { padding: [20, 20], maxZoom: 8 })
      })
      .catch(() => {
        this.mapTarget.innerHTML = '<div class="flex items-center justify-center h-full text-gray-400 text-sm p-8 text-center">Map data temporarily unavailable.</div>'
      })
  }

  getColor(county) {
    const data = this.statsValue[county]
    if (!data) return "#e5e7eb"
    const intensity = Math.sqrt(data.total / this.maxTotal)
    const lightness  = Math.round(75 - intensity * 45)
    return `hsl(150, 70%, ${lightness}%)`
  }

  get maxTotal() {
    return Math.max(...Object.values(this.statsValue).map(d => d.total), 1)
  }

  normalise(props) {
    let raw = props.NAME_1 || props.NAME_TAG || props.COUNTY || props.name || props.NAME || props.county || ""
    if ((!raw || raw === "NA") && props.VARNAME_1) raw = props.VARNAME_1
    if (raw === "Corcaigh") raw = "Cork"
    return raw
      .replace(/^Co(?:\.|\s+)/i, "")
      .replace(/^County\s+/i, "")
      .replace(/\s+City\s+and\s+County$/i, "")
      .replace(/\s+City$/i, "")
      .replace(/\s+County$/i, "")
      .trim()
  }

  showCounty(name) {
    const data = this.statsValue[name]
    this.placeholderTarget.classList.add("hidden")
    this.detailTarget.classList.remove("hidden")

    this.countyNameTarget.textContent = name
    this.countyTotalTarget.textContent = data ? `${data.total.toLocaleString()} total lookups` : "No data yet"

    this.issuesTarget.innerHTML = ""
    if (data?.top?.length) {
      data.top.forEach((item, i) => {
        const li = document.createElement("li")
        li.className = "flex items-start gap-3 p-3 bg-gray-50 rounded-lg"
        li.innerHTML = `
          <span class="text-irish font-bold text-lg w-6 shrink-0">#${i + 1}</span>
          <div class="flex-1">
            <p class="font-semibold text-gray-800 text-sm leading-tight">${item.name}</p>
            <p class="text-gray-400 text-xs mt-0.5">${item.count.toLocaleString()} lookups</p>
          </div>`
        this.issuesTarget.appendChild(li)
      })
    } else {
      this.issuesTarget.innerHTML = '<li class="text-gray-400 text-sm italic">No data yet for this county.</li>'
    }

    if (this.hasReportLinkTarget) {
      const separator = this.reportBasePathValue.includes("?") ? "&" : "?"
      this.reportLinkTarget.href = `${this.reportBasePathValue}${separator}browse=county&county=${encodeURIComponent(name)}`
    }
  }

  resetPanel() {
    this.placeholderTarget.classList.remove("hidden")
    this.detailTarget.classList.add("hidden")
  }
}
