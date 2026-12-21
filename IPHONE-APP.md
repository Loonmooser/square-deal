# Installing the iPhone app

GitHub builds Square Deal as an **unsigned** iPhone app (`SquareDeal-unsigned.ipa`). You sign it with your own Apple ID and install it from your PC with **Sideloadly**, the same way as your other sideloaded apps.

## Get the app file

Either:
- **GitHub:** repo → **Actions** → the latest **Build iPhone app (unsigned)** run → **Artifacts** → `SquareDeal-unsigned-ipa` (it downloads as a zip; unzip it to get the `.ipa`), or
- **Direct:** https://github.com/Loonmooser/square-deal/raw/build-output/SquareDeal-unsigned.ipa

A new build runs on its own whenever the game changes on `main`. You can also start one from **Actions → Build iPhone app (unsigned) → Run workflow**.

## Install with Sideloadly

1. Plug the iPhone into the PC and open Sideloadly.
2. Drag `SquareDeal-unsigned.ipa` onto Sideloadly, enter your Apple ID, and press **Start**.
3. On the iPhone, the first time: **Settings → General → VPN & Device Management** → your Apple ID → **Trust**. If iOS asks, turn on **Developer Mode** (Settings → Privacy & Security) and restart.

With a free Apple ID, the app stops opening after **7 days**. Re-run Sideloadly (or use its auto-refresh) to re-sign it. Your saved game, stats and screen time settings stay as long as you don't delete the app.

## What's different from the website version

- Runs fully offline; the game is inside the app.
- Real iPhone haptics instead of Safari's workaround.
- "Ask for more time" opens Messages directly.
- Sound follows the ring/silent switch, like most games.
