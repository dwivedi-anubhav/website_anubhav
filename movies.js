// Both scientific fields share one encoded timeline, so playback cannot drift.
(() => {
  const video = document.getElementById('flow-animation');
  const controls = document.querySelector('.movie-controls');
  const button = document.getElementById('toggle-animation');
  if (!video || !controls || !button) return;
  const reducedMotion = window.matchMedia('(prefers-reduced-motion: reduce)');
  let userPaused = reducedMotion.matches;
  let visible = false;
  video.muted = true;
  video.controls = false;
  controls.hidden = false;
  const label = () => { button.textContent = video.paused ? 'Play animation' : 'Pause animation'; };
  const update = () => {
    if (visible && !document.hidden && !userPaused) {
      video.play().catch(() => { video.controls = true; label(); });
    } else {
      video.pause();
    }
    label();
  };
  button.addEventListener('click', () => { userPaused = !video.paused; update(); });
  video.addEventListener('play', label);
  video.addEventListener('pause', label);
  document.addEventListener('visibilitychange', update);
  reducedMotion.addEventListener('change', event => { userPaused = event.matches; update(); });
  if ('IntersectionObserver' in window) {
    new IntersectionObserver(entries => {
      visible = entries[0].isIntersecting;
      update();
    }, { threshold: 0 }).observe(video);
  } else {
    visible = true;
  }
  update();
})();
