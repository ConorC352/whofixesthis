import test, { afterEach, before } from "node:test"
import assert from "node:assert/strict"
import LocationPickerController from "../../app/javascript/controllers/location_picker_controller.js"

const originalFetch = global.fetch

// Node.js does not expose navigator.geolocation; stub it so locate() does not
// exit early before reaching the code under test.
before(() => {
  if (typeof globalThis.navigator === "undefined") globalThis.navigator = {}
  if (!("geolocation" in globalThis.navigator)) {
    Object.defineProperty(globalThis.navigator, "geolocation", {
      value: {},
      configurable: true
    })
  }
})

const square = (west, south, east, north) => [[
  [west, south],
  [east, south],
  [east, north],
  [west, north],
  [west, south]
]]

const feature = (county, councilId, councilName, coordinates) => ({
  type: "Feature",
  properties: { county, council_id: councilId, council_name: councilName },
  geometry: { type: "Polygon", coordinates }
})

const boundaries = {
  type: "FeatureCollection",
  features: [
    feature("Dublin", 176, "Dublin City Council", square(-6.4, 53.25, -6.1, 53.45)),
    feature("Cork", 178, "Cork County Council", square(-8.7, 51.7, -8.2, 52.0)),
    feature("Cork", 177, "Cork City Council", square(-8.55, 51.85, -8.4, 51.95)),
    feature("Mayo", 155, "Mayo County Council", square(-9.5, 53.7, -9.3, 53.9))
  ]
}

function controller() {
  const instance = Object.create(LocationPickerController.prototype)
  instance.boundariesUrlValue = "/stats/councils.geojson"
  return instance
}

function mockBoundaries(data = boundaries) {
  global.fetch = async () => ({ ok: true, json: async () => data })
}

function locateController(location) {
  const instance = controller()
  instance.getPosition = async () => ({ coords: { latitude: 53.35, longitude: -6.25 } })
  instance.locationFor = async () => location
  instance.applyLocation = applied => { instance.applied = applied }
  instance.setBusy = busy => { instance.busy = busy }
  instance.setStatus = (message, tone) => { instance.status = { message, tone } }
  Object.defineProperty(instance, "element", {
    value: { requestSubmit: () => { instance.submitted = true } },
    writable: true,
    configurable: true
  })
  return instance
}

afterEach(() => {
  global.fetch = originalFetch
})

test("Dublin City centre resolves directly without ambiguity", async () => {
  mockBoundaries()

  const location = await controller().locationFor({ latitude: 53.35, longitude: -6.25 })

  assert.deepEqual(location, {
    county: "Dublin",
    councilId: 176,
    councilName: "Dublin City Council"
  })
})

test("Cork City wins over overlapping Cork County", async () => {
  mockBoundaries()

  const location = await controller().locationFor({ latitude: 51.9, longitude: -8.475 })

  assert.deepEqual(location, {
    county: "Cork",
    councilId: 177,
    councilName: "Cork City Council"
  })
})

test("a point outside every boundary falls back to the nearest council as ambiguous", async () => {
  mockBoundaries()

  // Point is just outside the Mayo boundary but within MAX_NEAREST_DISTANCE_KM
  const location = await controller().locationFor({ latitude: 53.85, longitude: -9.25 })

  assert.equal(location.county, "Mayo")
  assert.equal(location.councilName, "Mayo County Council")
  assert.equal(location.ambiguous, true)
})

test("a point far outside Ireland returns no location", async () => {
  mockBoundaries()

  assert.equal(await controller().locationFor({ latitude: 55.5, longitude: -5.5 }), null)
})

test("polygon holes are excluded", () => {
  const instance = controller()
  const geometry = {
    type: "Polygon",
    coordinates: [
      square(-6.5, 53.2, -6.0, 53.5)[0],
      square(-6.3, 53.3, -6.2, 53.4)[0]
    ]
  }

  assert.equal(instance.contains(geometry, -6.25, 53.35), false)
  assert.equal(instance.contains(geometry, -6.45, 53.25), true)
})

test("applyLocation sets county and council and clears any Eircode", () => {
  const instance = controller()
  const county = { value: "" }
  const council = { value: "" }
  const eircode = { value: "D01 X2Y3" }
  Object.assign(instance, {
    hasCountyTarget: true,
    countyTarget: county,
    hasCouncilTarget: true,
    councilTarget: council,
    hasEircodeTarget: true,
    eircodeTarget: eircode
  })

  instance.applyLocation({ county: "Dublin", councilId: 176 })

  assert.equal(county.value, "Dublin")
  assert.equal(council.value, "176")
  assert.equal(eircode.value, "")
})

test("an unambiguous location applies and auto-submits", async () => {
  const instance = locateController({
    county: "Dublin",
    councilId: 176,
    councilName: "Dublin City Council"
  })

  await instance.locate()

  assert.deepEqual(instance.applied, {
    county: "Dublin",
    councilId: 176,
    councilName: "Dublin City Council"
  })
  assert.equal(instance.submitted, true)
  assert.equal(instance.busy, false)
  assert.equal(instance.status.tone, "success")
})

test("an ambiguous location warns and does not submit", async () => {
  const instance = locateController({
    county: "Mayo",
    councilId: 155,
    councilName: "Mayo County Council",
    ambiguous: true
  })

  await instance.locate()

  assert.equal(instance.submitted, undefined)
  assert.equal(instance.busy, false)
  assert.equal(instance.status.tone, "warning")
  assert.match(instance.status.message, /not sure which council area/i)
})

test("a geolocation error tells the user to choose a county or Eircode", async () => {
  const instance = locateController(null)
  instance.getPosition = async () => { throw { code: 1 } }

  await instance.locate()

  assert.equal(instance.submitted, undefined)
  assert.equal(instance.busy, false)
  assert.equal(instance.status.tone, "error")
  assert.match(instance.status.message, /permission was denied/i)
  assert.match(instance.status.message, /Eircode/i)
})

test("normaliseCounty strips city and county suffixes", () => {
  const instance = controller()

  assert.equal(instance.normaliseCounty({ county: "Dublin City" }), "Dublin")
  assert.equal(instance.normaliseCounty({ county: "Galway County" }), "Galway")
  assert.equal(instance.normaliseCounty({ county: "Cork City and County" }), "Cork")
})
