# Square Deal

A calm, fair 8×8 block puzzle for iPhone, with no ads, revives, currencies, streaks or difficulty that changes based on how you play.

- **Play:** open the site in Safari, tap Share → **Add to Home Screen**, and launch it from the icon. It runs full-screen and works offline.
- **Themes:** Ocean and Forest, from the Menu.
- **Fair deals:** pieces come from fixed odds, and every hand of three is checked to be fully placeable before it's dealt. The odds and rules are listed in the Menu.
- **Screen time (optional):** a daily limit set from another phone with `controller.html`. See [SCREEN-TIME-SETUP.md](SCREEN-TIME-SETUP.md).

## Files

| File | What it is |
| --- | --- |
| `index.html` | The whole game: code, art, sound and music in one file |
| `controller.html` | Screen time controller page |
| `firebase-config.js` | Firebase project settings for screen time (not secret) |
| `firestore.rules` | Database rules to paste into Firebase |
| `manifest.webmanifest`, `sw.js`, `icons/` | Home-screen app and offline support |
