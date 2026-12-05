/* Menouer Travel — service worker minimal: réseau d'abord pour l'app, cache pour les icônes */
const CACHE = "mt-v18";
self.addEventListener("install", e => { self.skipWaiting(); });
self.addEventListener("activate", e => { e.waitUntil(caches.keys().then(ks => Promise.all(ks.filter(k => k !== CACHE).map(k => caches.delete(k)))).then(() => clients.claim())); });
self.addEventListener("fetch", e => {
  const url = new URL(e.request.url);
  if (url.pathname.endsWith("icon-192.png") || url.pathname.endsWith("icon-512.png") || url.pathname.endsWith("manifest.json")) {
    e.respondWith(caches.open(CACHE).then(c => c.match(e.request).then(r => r || fetch(e.request).then(res => { c.put(e.request, res.clone()); return res; }))));
    return;
  }
  const req = e.request.mode === "navigate" || url.pathname.endsWith(".html") || url.pathname.endsWith("/") ? new Request(e.request, { cache: "no-store" }) : e.request;
  e.respondWith(fetch(req).catch(() => caches.match(e.request)));
});
self.addEventListener("push", e => {
  let d = {};
  try { d = e.data ? e.data.json() : {}; } catch (err) {}
  const title = d.title || "منور ترافل — إشعار جديد";
  const silentMode = d.style === "silent";
  e.waitUntil(self.registration.showNotification(title, {
    body: d.body || "", icon: "icon-192.png", badge: "icon-192.png",
    dir: "rtl", lang: "ar", tag: "mt-" + (d.id || "x"), renotify: !silentMode,
    silent: silentMode,
    vibrate: silentMode ? undefined : [200, 100, 200], data: { url: "./" }
  }).then(() => {
    // شارة حمراء برقم على أيقونة التطبيق في الشاشة الرئيسية (كما في التطبيقات الأخرى)
    if ("setAppBadge" in self.navigator) {
      return self.registration.getNotifications().then(list => {
        const n = (typeof d.badge === "number" && d.badge > 0) ? d.badge : Math.max(1, list.length);
        return self.navigator.setAppBadge(n).catch(() => {});
      }).catch(() => {});
    }
  }));
});
self.addEventListener("notificationclick", e => {
  e.notification.close();
  e.waitUntil(clients.matchAll({ type: "window" }).then(list => {
    if (list.length) return list[0].focus();
    return clients.openWindow("./");
  }));
});
