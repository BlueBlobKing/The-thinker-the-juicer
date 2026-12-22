<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Reaction Speed Test</title>
  <style>
    * { box-sizing: border-box; margin: 0; padding: 0; }
    body {
      font-family: system-ui, -apple-system, sans-serif;
      background: #1e293b;
      color: white;
      height: 100vh;
      display: flex;
      flex-direction: column;
      justify-content: center;
      align-items: center;
      text-align: center;
      cursor: pointer;
      user-select: none;
      padding: 24px;
      transition: background 0.15s;
    }
    body.waiting { background: #991b1b; }
    body.ready { background: #15803d; }
    h1 { font-size: clamp(1.8rem, 5vw, 3rem); margin-bottom: 12px; }
    p { font-size: 1.1rem; opacity: 0.9; }
    .best {
      margin-top: 24px;
      font-size: 0.95rem;
      background: rgba(0, 0, 0, 0.25);
      padding: 8px 16px;
      border-radius: 999px;
    }
  </style>
</head>
<body onclick="handleClick()">
  <h1 id="headline">Click Anywhere to Start</h1>
  <p id="subtext">Wait for the screen to turn green, then click as fast as you can!</p>
  <div class="best">Best Time: <span id="bestTime">--</span></div>

  <script>
    let state = "idle";
    let startTime = 0;
    let timer = null;
    let best = null;

    const headline = document.getElementById("headline");
    const subtext = document.getElementById("subtext");
    const bestEl = document.getElementById("bestTime");

    function handleClick() {
      if (state === "idle") {
        state = "waiting";
        document.body.className = "waiting";
        headline.textContent = "Wait for Green...";
        subtext.textContent = "Do not click yet.";

        const delay = 1500 + Math.random() * 3000;
        timer = setTimeout(() => {
          state = "ready";
          document.body.className = "ready";
          headline.textContent = "CLICK NOW!";
          subtext.textContent = "Go!";
          startTime = performance.now();
        }, delay);

      } else if (state === "waiting") {
        clearTimeout(timer);
        state = "idle";
        document.body.className = "";
        headline.textContent = "Too Soon!";
        subtext.textContent = "Click anywhere to try again.";

      } else if (state === "ready") {
        const reaction = Math.round(performance.now() - startTime);
        state = "idle";
        document.body.className = "";
        headline.textContent = reaction + " ms";
        subtext.textContent = "Nice! Click anywhere to play again.";

        if (best === null || reaction < best) {
          best = reaction;
          bestEl.textContent = best + " ms";
        }
      }
    }
  </script>
</body>
</html>
