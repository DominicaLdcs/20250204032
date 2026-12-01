document.addEventListener("DOMContentLoaded", function () {
  // Reveal on scroll + animate skill bars
  const observer = new IntersectionObserver((entries) => {
    entries.forEach((entry) => {
      if (entry.isIntersecting) {
        entry.target.classList.add("visible");
        entry.target.querySelectorAll(".progress-bar[data-level]").forEach((bar) => {
          bar.style.width = bar.dataset.level + "%";
        });
        observer.unobserve(entry.target);
      }
    });
  }, { threshold: 0.15 });
  document.querySelectorAll(".reveal").forEach((el) => observer.observe(el));

  // Active nav link while scrolling
  const sections = document.querySelectorAll("section[id]");
  const links = document.querySelectorAll(".navbar-nav .nav-link");
  const toTop = document.getElementById("toTop");
  window.addEventListener("scroll", () => {
    let current = "";
    sections.forEach((s) => { if (window.scrollY >= s.offsetTop - 120) current = s.id; });
    links.forEach((l) => l.classList.toggle("active", l.getAttribute("href") === "#" + current));
    if (toTop) toTop.style.display = window.scrollY > 400 ? "block" : "none";
  });
  if (toTop) toTop.addEventListener("click", () => window.scrollTo({ top: 0, behavior: "smooth" }));

  // Close mobile menu after clicking a link
  links.forEach((l) => l.addEventListener("click", () => {
    const nav = document.getElementById("nav");
    if (nav && nav.classList.contains("show")) bootstrap.Collapse.getOrCreateInstance(nav).hide();
  }));

  // Scroll to contact form after a validation error
  const target = document.body.dataset.scroll;
  if (target) {
    const el = document.getElementById(target);
    if (el) el.scrollIntoView();
  }
});
