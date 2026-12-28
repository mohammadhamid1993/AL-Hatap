{{flutter_js}}
{{flutter_build_config}}

// Android browsers offer the installation once, maybe before the app has
// started. The app asks at its own moment: see lib/install.
window.addEventListener('beforeinstallprompt', (event) => {
  event.preventDefault();
  window.installEvent = event;
});
window.addEventListener('appinstalled', () => { window.installEvent = null; });

_flutter.loader.load();

if ('serviceWorker' in navigator) {
  // Without it everything works, only not offline.
  window.addEventListener('load', () => {
    navigator.serviceWorker.register('sw.js').catch(console.warn);
  });
}
