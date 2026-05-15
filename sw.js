var CACHE_NAME = 'fms-v2';
var ASSETS_TO_CACHE = [
  '/select.html',
  '/index.html',
  '/personal-login.html',
  '/main.html',
  '/css/style.css',
  '/js/auth.js',
  '/js/store.js',
  '/js/app.js',
  '/manifest.json',
  '/icon-192.svg',
  '/icon-512.svg',
];

// Install: cache all core assets
self.addEventListener('install', function(event) {
  event.waitUntil(
    caches.open(CACHE_NAME).then(function(cache) {
      return cache.addAll(ASSETS_TO_CACHE).catch(function(err) {
        console.log('Cache addAll error (non-fatal):', err);
      });
    })
  );
  self.skipWaiting();
});

// Activate: clean old caches
self.addEventListener('activate', function(event) {
  event.waitUntil(
    caches.keys().then(function(keys) {
      return Promise.all(
        keys.filter(function(key) { return key !== CACHE_NAME; })
          .map(function(key) { return caches.delete(key); })
      );
    })
  );
  self.clients.claim();
});

// Fetch: cache-first for static assets, network-first for data
self.addEventListener('fetch', function(event) {
  var url = new URL(event.request.url);

  // Attempt network first, fall back to cache
  event.respondWith(
    fetch(event.request).then(function(response) {
      // Cache successful responses for static assets
      if (response.ok && event.request.method === 'GET') {
        var cloned = response.clone();
        caches.open(CACHE_NAME).then(function(cache) {
          cache.put(event.request, cloned);
        });
      }
      return response;
    }).catch(function() {
      return caches.match(event.request);
    })
  );
});
