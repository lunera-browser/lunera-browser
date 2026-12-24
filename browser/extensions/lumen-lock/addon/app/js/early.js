// Vor dem ersten Bild: Hintergrund und Helligkeit vom letzten Öffnen, app.js übernimmt danach
try {
  const last = JSON.parse(localStorage.getItem('lunera-boot'));
  if (last && /^rgb/.test(last.bg)) {
    document.documentElement.dataset.theme = last.theme === 'light' ? 'light' : 'dark';
    document.documentElement.style.setProperty('--boot-bg', last.bg);
    document.documentElement.style.backgroundColor = last.bg;
  }
} catch { /* erstes Öffnen */ }
