/* Homepage treatment carousels: separate scroll-snap tracks for hair and skin. */
(function treatmentCarousels() {
  const reduceMotion = window.matchMedia("(prefers-reduced-motion: reduce)").matches;

  document.querySelectorAll(".treatment-carousel").forEach((carousel) => {
    const track = carousel.querySelector(".treatment-track");
    const previous = carousel.querySelector(".tr-prev");
    const next = carousel.querySelector(".tr-next");
    const cards = [...track.querySelectorAll(".treatment-card")];
    if (!cards.length) {
      previous.hidden = true;
      next.hidden = true;
      return;
    }

    const gap = () => parseFloat(getComputedStyle(track).columnGap) || 0;
    const step = () => cards[0].getBoundingClientRect().width + gap();
    const updateButtons = () => {
      const maxScroll = track.scrollWidth - track.clientWidth;
      previous.disabled = track.scrollLeft <= 1;
      next.disabled = track.scrollLeft >= maxScroll - 1;
      previous.hidden = maxScroll <= 1;
      next.hidden = maxScroll <= 1;
    };
    const scroll = (direction) =>
      track.scrollBy({
        left: direction * step(),
        behavior: reduceMotion ? "auto" : "smooth",
      });

    previous.addEventListener("click", () => scroll(-1));
    next.addEventListener("click", () => scroll(1));
    track.addEventListener("scroll", updateButtons, { passive: true });
    window.addEventListener("resize", updateButtons);
    updateButtons();
  });
})();
