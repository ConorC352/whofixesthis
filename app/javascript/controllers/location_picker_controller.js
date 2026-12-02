import { Controller } from "@hotwired/stimulus"

const MAX_NEAREST_DISTANCE_KM = 10

export default class extends Controller {
  static targets = ["button", "label", "status", "county", "council", "eircode"]
  static values  = { boundariesUrl: String }

  connect() {
    if (!("geolocation" in navigator)) return

    this.buttonTarget.hidden = false
  }

  async locate() {
    if (!("geolocation" in navigator)) return

    this.setBusy(true)
    this.setStatus("Finding your council area…", "muted")

    try {
      const position = await this.getPosition()
      const location = await this.locationFor(position.coords)

      if (location && !location.ambiguous) {
        this.applyLocation(location)
        this.setStatus(`We think you’re in ${location.councilName || `Co. ${location.county}`}.`, "success")
        this.element.requestSubmit()
      } else if (location?.ambiguous) {
        this.setStatus("We’re not sure which council area that is. Choose a county or enter an Eircode below.", "warning")
      } else {
        this.setStatus("We couldn’t match that to an Irish council area. Choose a county or enter an Eircode below.", "error")
      }
    } catch (error) {
      this.setStatus(this.errorMessage(error), "error")
    } finally {
      this.setBusy(false)
    }
  }

  getPosition() {
    return new Promise((resolve, reject) => {
      navigator.geolocation.getCurrentPosition(resolve, reject, {
        enableHighAccuracy: true,
        timeout: 10000,
        maximumAge: 60000
      })
    })
  }

  async locationFor({ latitude, longitude }) {
    const response = await fetch(this.boundariesUrlValue)
    if (!response.ok) throw new Error("geojson-unavailable")

    const data = await response.json()
    const matches = data.features?.filter(feature =>
      this.contains(feature.geometry, longitude, latitude)) || []

    const cityMatch = matches.find(feature =>
      ["Cork", "Galway"].includes(this.normaliseCounty(feature.properties)) &&
      feature.properties?.council_name?.includes("City Council"))

    if (cityMatch && matches.length > 1) return this.locationFrom(cityMatch)
    if (matches.length === 1) return this.locationFrom(matches[0])
    if (matches.length > 1) return { ...this.locationFrom(matches[0]), ambiguous: true }

    const nearest = this.nearestFeature(data, longitude, latitude)
    return nearest ? { ...this.locationFrom(nearest), ambiguous: true } : null
  }

  locationFrom(feature) {
    return {
      county: this.normaliseCounty(feature.properties),
      councilId: feature.properties?.council_id,
      councilName: feature.properties?.council_name
    }
  }

  contains(geometry, longitude, latitude) {
    if (!geometry) return false
    if (geometry.type === "Polygon") return this.pointInPolygon([longitude, latitude], geometry.coordinates)
    if (geometry.type === "MultiPolygon") return geometry.coordinates.some(polygon => this.pointInPolygon([longitude, latitude], polygon))
    return false
  }

  nearestFeature(data, longitude, latitude) {
    let nearest = null
    let nearestKm = Infinity
    const longitudeScale = Math.cos(latitude * Math.PI / 180)

    data.features?.forEach(feature => {
      const polygons = feature.geometry?.type === "Polygon"
        ? [feature.geometry.coordinates]
        : feature.geometry?.coordinates

      polygons?.forEach(polygon => {
        polygon[0]?.forEach(([x, y]) => {
          const dx = (longitude - x) * longitudeScale
          const dy = latitude - y
          const distanceKm = Math.hypot(dx, dy) * 111

          if (distanceKm < nearestKm) {
            nearestKm = distanceKm
            nearest = feature
          }
        })
      })
    })

    return nearestKm <= MAX_NEAREST_DISTANCE_KM ? nearest : null
  }

  pointInPolygon(point, polygon) {
    if (!polygon?.length || !this.pointInRing(point, polygon[0])) return false

    return !polygon.slice(1).some(ring => this.pointInRing(point, ring))
  }

  pointInRing([longitude, latitude], ring) {
    let inside = false

    for (let i = 0, j = ring.length - 1; i < ring.length; j = i++) {
      const [xi, yi] = ring[i]
      const [xj, yj] = ring[j]
      const crosses = ((yi > latitude) !== (yj > latitude)) &&
        (longitude < ((xj - xi) * (latitude - yi)) / (yj - yi) + xi)

      if (crosses) inside = !inside
    }

    return inside
  }

  applyLocation({ county, councilId }) {
    if (this.hasCountyTarget) this.countyTarget.value = county
    if (this.hasCouncilTarget && councilId) this.councilTarget.value = String(councilId)
    if (this.hasEircodeTarget) this.eircodeTarget.value = ""
  }

  setBusy(busy) {
    this.buttonTarget.disabled = busy
    this.labelTarget.textContent = busy ? "Finding your council area…" : "Use my location"
  }

  setStatus(message, tone) {
    this.statusTarget.textContent = message
    this.statusTarget.classList.remove("text-gray-500", "text-red-700", "text-amber-700", "text-irish")

    if (tone === "error") {
      this.statusTarget.classList.add("text-red-700")
    } else if (tone === "warning") {
      this.statusTarget.classList.add("text-amber-700")
    } else if (tone === "success") {
      this.statusTarget.classList.add("text-irish")
    } else {
      this.statusTarget.classList.add("text-gray-500")
    }
  }

  errorMessage(error) {
    if (error?.message === "geojson-unavailable") {
      return "We couldn’t load the location map. Choose a county or enter an Eircode below."
    }
    if (error?.code === 1) {
      return "Location permission was denied. Choose a county or enter an Eircode below."
    }
    if (error?.code === 2) {
      return "We couldn’t get your location. Choose a county or enter an Eircode below."
    }
    if (error?.code === 3) {
      return "Finding your location took too long. Choose a county or enter an Eircode below."
    }
    return "We couldn’t use your location. Choose a county or enter an Eircode below."
  }

  normaliseCounty(props) {
    let raw = props.county || props.NAME_1 || props.NAME_TAG || props.COUNTY || props.name || props.NAME || ""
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
}
