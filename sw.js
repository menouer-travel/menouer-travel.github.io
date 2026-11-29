/* Menouer Travel — service worker minimal: réseau d'abord pour l'app, cache pour les icônes */
const CACHE = "mt-v2";
self.addEventListener("install", e => { self.skipWaiting(); });
self.addEventListener("activate", e => { e.waitUntil(clients.claim()); });
self.addEventListener("fetch", e => {
  const url = new URL(e.request.url);
  if (url.pathname.endsWith("icon-192.png") || url.pathname.endsWith("icon-512.png") || url.pathname.endsWith("manifest.json")) {
    e.respondWith(caches.open(CACHE).then(c => c.match(e.request).then(r => r || fetch(e.request).then(res => { c.put(e.request, res.clone()); return res; }))));
    return;
  }
  const req = e.request.mode === "navigate" || url.pathname.endsWith(".html") || url.pathname.endsWith("/") ? new Request(e.request, { cache: "no-store" }) : e.request;
  e.respondWith(fetch(req).catch(() => caches.match(e.request)));
});
self.addEventListener("notificationclick", e => {
  e.notification.close();
  e.waitUntil(clients.matchAll({ type: "window" }).then(list => {
    if (list.length) return list[0].focus();
    return clients.openWindow("./");
  }));
});
