const CACHE = "lens-mark-shortcut-v1";
const CACHE_PREFIX = "lens-mark-shortcut-";
const FILES = ["./", "./index.html", "./style.css", "./config.js",
               "./manifest.webmanifest", "./assets/lens-mascot.png"];
self.addEventListener("install", event => {
  event.waitUntil(caches.open(CACHE).then(cache => cache.addAll(FILES)));
  self.skipWaiting();
});
self.addEventListener("activate", event => {
  event.waitUntil(caches.keys().then(keys =>
    Promise.all(keys.filter(key => key.startsWith(CACHE_PREFIX) && key !== CACHE)
      .map(key => caches.delete(key)))
  ));
  self.clients.claim();
});
self.addEventListener("fetch", event => {
  if (event.request.method === "GET") {
    event.respondWith(caches.match(event.request).then(hit =>
      hit || fetch(event.request).catch(() => caches.match("./index.html"))
    ));
  }
});
