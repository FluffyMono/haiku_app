// gsap.to()... infinity and beyond!
// import { gsap } from "gsap";
// import { useGSAP } from "@gsap/react";
    
// import { CustomEase } from "gsap/CustomEase";
// import { RoughEase, ExpoScaleEase, SlowMo } from "gsap/EasePack";
    
// import { Flip } from "gsap/Flip";
// import { ScrollTrigger } from "gsap/ScrollTrigger";
// import { Observer } from "gsap/Observer";
// import { ScrollToPlugin } from "gsap/ScrollToPlugin";
// import { Draggable } from "gsap/Draggable";
// import { MotionPathPlugin } from "gsap/MotionPathPlugin";
// import { EaselPlugin } from "gsap/EaselPlugin";
// import { PixiPlugin } from "gsap/PixiPlugin";
// import { TextPlugin } from "gsap/TextPlugin";
// gsap.registerPlugin(useGSAP,Flip,ScrollTrigger,Observer,ScrollToPlugin,Draggable,MotionPathPlugin,EaselPlugin,PixiPlugin,TextPlugin,RoughEase,ExpoScaleEase,SlowMo,CustomEase);
// //To learn more about using GreenSock's bonus plugins for free on CodePen visit: https://gsap.com/trial
// document.addEventListener("turbo:load", (event) => {
    
//     gsap.registerPlugin(Flip, ScrollTrigger, Observer, ScrollToPlugin, Draggable, MotionPathPlugin, EaselPlugin, PixiPlugin, TextPlugin, RoughEase, ExpoScaleEase, SlowMo, CustomEase);

//     gsap.fromTo("#title-section", {
//       opacity: 0
//     },{
//       opacity: 1,
//       y: -400,
//       duration: 4,
//     });
//   });

// import { gsap } from "gsap";

// document.addEventListener("DOMContentLoaded", () => {
//   gsap.fromTo("#title-section", {
//     opacity: 0,
//     y: 100,
//   }, {
//     opacity: 1,
//     y: 0,
//     duration: 2,
//     ease: "power2.out",
//   });
// });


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
    // 透明不透明のループ
    // onComplete: () => {
    //   gsap.to("#subtitle", {
    //     opacity: 0,
    //     duration: 3,
    //     repeat: -1,
    //     yoyo: true
    //   });
    // }
  });
});

