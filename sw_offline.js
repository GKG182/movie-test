self.addEventListener('install', e => self.skipWaiting());
self.addEventListener('activate', e => e.waitUntil(self.clients.claim()));

self.addEventListener('fetch', function(event) {
  const url = event.request.url;
  if (url.includes('gstatic.com/flutter-canvaskit')) {
    const filename = url.split('/').pop();
    const newUrl = '/canvaskit/chromium/' + filename;
    event.respondWith(
      fetch(newUrl).catch(() => {
        console.log('[SW] Local canvaskit not found, falling back to CDN for', filename);
        return fetch(event.request);
      })
    );
  }
});