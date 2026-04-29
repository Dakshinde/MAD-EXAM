const cacheName = 'v2';
const assets = ['index.html', 'style.css', 'manifest.json', 'icon.svg'];

self.addEventListener('install', (e) => {
    e.waitUntil(caches.open(cacheName).then(cache => cache.addAll(assets)));
});

self.addEventListener('fetch', (e) => {
    e.respondWith(caches.match(e.request).then(res => res || fetch(e.request)));
});
