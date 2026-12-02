const CACHE_VERSION = 'v1'
const STATIC_CACHE = `whofixesthis-static-${CACHE_VERSION}`
const PAGE_CACHE = `whofixesthis-pages-${CACHE_VERSION}`

const PRECACHE_PAGES = ['/', '/browse', '/about', '/privacy']
const PRECACHE_DATA = ['/stats/councils.geojson']

self.addEventListener('install', event => {
  event.waitUntil(
    Promise.all([
      caches.open(PAGE_CACHE).then(cache =>
        Promise.allSettled(PRECACHE_PAGES.map(url => cache.add(url)))
      ),
      caches.open(STATIC_CACHE).then(cache =>
        Promise.allSettled(PRECACHE_DATA.map(url => cache.add(url)))
      )
    ]).then(() => self.skipWaiting())
  )
})

self.addEventListener('activate', event => {
  event.waitUntil(
    caches.keys()
      .then(keys => Promise.all(
        keys
          .filter(key => key !== STATIC_CACHE && key !== PAGE_CACHE)
          .map(key => caches.delete(key))
      ))
      .then(() => self.clients.claim())
  )
})

self.addEventListener('fetch', event => {
  const { request } = event
  const url = new URL(request.url)

  // Only handle GET requests from our own origin; skip admin routes
  if (request.method !== 'GET' || url.origin !== self.location.origin) return
  if (url.pathname.startsWith('/admin')) return

  // Fingerprinted static assets — cache first, populate on miss
  if (url.pathname.startsWith('/assets/')) {
    event.respondWith(
      caches.match(request).then(cached =>
        cached || fetch(request).then(response => {
          if (response.ok) {
            caches.open(STATIC_CACHE).then(cache => cache.put(request, response.clone()))
          }
          return response
        })
      )
    )
    return
  }

  // Council GeoJSON — cache first, refresh in background (stale-while-revalidate)
  if (url.pathname === '/stats/councils.geojson') {
    event.respondWith(
      caches.open(STATIC_CACHE).then(cache =>
        cache.match(request).then(cached => {
          const networkFetch = fetch(request).then(response => {
            if (response.ok) cache.put(request, response.clone())
            return response
          }).catch(() => null)
          return cached || networkFetch
        })
      )
    )
    return
  }

  // HTML pages — network first, fall back to cache, then homepage
  if (request.headers.get('accept')?.includes('text/html')) {
    event.respondWith(
      fetch(request)
        .then(response => {
          if (response.ok) {
            caches.open(PAGE_CACHE).then(cache => cache.put(request, response.clone()))
          }
          return response
        })
        .catch(() =>
          caches.match(request).then(cached => cached || caches.match('/'))
        )
    )
  }
})
