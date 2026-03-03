const year = document.getElementById("year");
const status = document.getElementById("adStatus");
const video = document.getElementById("adVideo");

year.textContent = new Date().getFullYear();

video.addEventListener("loadeddata", () => {
  status.textContent = "Sora ad loaded";
  status.style.background = "#d8f3d5";
  status.style.color = "#184d12";
});

video.addEventListener("error", () => {
  status.textContent = "Ad video not found yet";
  status.style.background = "#f7d9d9";
  status.style.color = "#5d1c1c";
});
