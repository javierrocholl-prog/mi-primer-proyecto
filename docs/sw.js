// Red primero; sin internet usa la copia guardada.
const PREFIJO = 'capibara-app-', CACHE = PREFIJO + 'v1';
const ARCHIVOS = ['./', 'manifest.webmanifest', 'baloo2.woff2', 'icon-192.png', 'icon-512.png'];

self.addEventListener('install', e => {
  self.skipWaiting();
  e.waitUntil(caches.open(CACHE).then(c => c.addAll(ARCHIVOS)));
});
self.addEventListener('activate', e => {
  e.waitUntil(caches.keys()
    .then(ks => Promise.all(ks.filter(k => k.startsWith(PREFIJO) && k !== CACHE).map(k => caches.delete(k))))
    .then(() => self.clients.claim()));
});
self.addEventListener('fetch', e => {
  if (e.request.method !== 'GET' || new URL(e.request.url).origin !== location.origin) return;
  e.respondWith((async () => {
    const cache = await caches.open(CACHE);
    try {
      const r = await fetch(e.request);
      if (r.ok) e.waitUntil(cache.put(e.request, r.clone()));
      return r;
    } catch (err) {
      const r = await cache.match(e.request, { ignoreSearch: true })
        || (e.request.mode === 'navigate' && await cache.match('./'));
      if (r) return r;
      throw err;
    }
  })());
});
