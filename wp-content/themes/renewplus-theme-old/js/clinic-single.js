/* Single clinic page: one-marker Leaflet map for the clinic. */
(function () {
  const el = document.getElementById("clMap");
  if (!el || !window.L) return;
  const pos = [+el.dataset.lat, +el.dataset.lng];
  const map = L.map(el, { scrollWheelZoom: false, zoomControl: true, attributionControl: true }).setView(pos, 14);
  L.tileLayer("https://server.arcgisonline.com/ArcGIS/rest/services/World_Street_Map/MapServer/tile/{z}/{y}/{x}", { maxZoom: 17, attribution: "Tiles &copy; Esri" }).addTo(map);
  const name = el.dataset.name.replace(/[&<>"]/g, c => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;" })[c]);
  const icon = L.divIcon({ className: "lc-mk-wrap", html: '<span class="lc-mk is-active"><i></i><b>' + name + "</b></span>", iconSize: [0, 0] });
  L.marker(pos, { icon, title: el.dataset.name, keyboard: false }).addTo(map);
})();
