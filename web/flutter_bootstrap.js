
{{flutter_js}}
{{flutter_build_config}}

(async () => {
  if ('serviceWorker' in navigator) {
    try {
      await navigator.serviceWorker.register('./sw.js');
      await navigator.serviceWorker.ready;

      console.log('Finora offline service worker is ready.');
    } catch (error) {
      console.warn('Service worker registration failed:', error);
    }
  }

  _flutter.loader.load({
    config: {
      canvasKitBaseUrl: './canvaskit/',
    },
  });
})();
