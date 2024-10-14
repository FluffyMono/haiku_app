import { gsap } from "gsap";

document.addEventListener("turbo:load", (event) => {

  gsap.fromTo("#subtitle", {
    opacity: 0,
    y: 50,
  }, {
    opacity: 1,
    y: 0,
    duration: 5,
    ease: "power2.out",
  });
});
