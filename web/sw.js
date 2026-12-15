// 100% Offline Service Worker for iPhone & iPad Safari Home Screen PWA
const CACHE_NAME = 'poli12-math-offline-v2';

const CORE_FILES = [
  './',
  './index.html',
  './manifest.json',
  './favicon.png',
  './flutter.js',
  './flutter_bootstrap.js',
  './icons/apple-touch-icon-180.png',
  './icons/Icon-192.png',
  './icons/Icon-512.png'
];

// Only pre-cache the exact CanvasKit needed by Safari/Web + all fonts & app JS
// so iPhone/iPad Safari completes offline caching fast and well within quota.
function shouldPrecache(url) {
  if (!url) return false;
  if (url.endsWith('.symbols') || url.endsWith('.map')) return false;
  if (url.startsWith('canvaskit/')) {
    return url === 'canvaskit/canvaskit.js' || url === 'canvaskit/canvaskit.wasm';
  }
  return true;
}

self.addEventListener('install', (event) => {
  event.waitUntil((async () => {
    const cache = await caches.open(CACHE_NAME);
    const urlsToCache = new Set(CORE_FILES);

    try {
      const resp = await fetch('./precache_manifest.json', { cache: 'no-cache' });
      if (resp.ok) {
        const manifest = await resp.json();
        const entries = Array.isArray(manifest)
          ? manifest
          : (Array.isArray(manifest.entries)
              ? manifest.entries
              : (Array.isArray(manifest.files) ? manifest.files : []));
        for (const item of entries) {
          const rawUrl = typeof item === 'string' ? item : (item && (item.url || item.path));
          if (rawUrl && shouldPrecache(rawUrl)) {
            urlsToCache.add(rawUrl.startsWith('./') || rawUrl.startsWith('/') ? rawUrl : './' + rawUrl);
          }
        }
      }
    } catch (_) {}

    for (const url of urlsToCache) {
      try {
        await cache.add(url);
      } catch (_) {}
    }
    await self.skipWaiting();
  })());
});

self.addEventListener('activate', (event) => {
  event.waitUntil((async () => {
    const keys = await caches.keys();
    await Promise.all(
      keys.filter((k) => k !== CACHE_NAME).map((k) => caches.delete(k))
    );
    await self.clients.claim();
  })());
});

self.addEventListener('fetch', (event) => {
  if (event.request.method !== 'GET') return;
  const reqUrl = new URL(event.request.url);
  if (reqUrl.origin !== self.location.origin) return;

  // Navigation requests: network-first with instant offline cache fallback
  if (event.request.mode === 'navigate') {
    event.respondWith((async () => {
      const cache = await caches.open(CACHE_NAME);
      try {
        const net = await fetch(event.request);
        if (net && net.ok) {
          cache.put('./index.html', net.clone());
          return net;
        }
      } catch (_) {}
      return (await cache.match('./index.html')) || (await cache.match('./'));
    })());
    return;
  }

  // Static assets (main.dart.js, local CanvasKit, Kurdish/Math TTF fonts, icons):
  // Cache-first for instant 100% offline launch on iPhone & iPad Safari!
  event.respondWith((async () => {
    const cache = await caches.open(CACHE_NAME);
    const cached = await cache.match(event.request, { ignoreSearch: false });
    if (cached) return cached;
    try {
      const net = await fetch(event.request);
      if (net && net.ok) {
        cache.put(event.request, net.clone());
      }
      return net;
    } catch (_) {
      return cached || Response.error();
    }
  })());
});
