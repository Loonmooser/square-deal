# Square Deal

A calm, fair 8×8 block puzzle for iPhone, with no ads, revives, currencies, streaks or difficulty that changes based on how you play.

- **Play:** open the site in Safari, tap Share → **Add to Home Screen**, and launch it from the icon. It runs full-screen and works offline.
- **Themes:** Ocean and Forest, from the Menu.
- **Block colors (optional):** give every piece size (1 to 9 squares) its own color, picked on a color wheel or typed as RGB or hex. Menu → **Block colors**.
- **Fair deals:** pieces come from fixed odds, and every hand of three is checked to be fully placeable before it's dealt. The odds and rules are listed in the Menu.
- **Screen time (optional):** a daily limit with a parent PIN. When time runs out, the player can text a parent for more time, and the parent sends back a code from `unlock.html`. See [SCREEN-TIME-SETUP.md](SCREEN-TIME-SETUP.md).

## Files

| File | What it is |
| --- | --- |
| `index.html` | The whole game: code, art, sound and music in one file |
| `unlock.html` | Parent's page that turns a request into an unlock code |
| `manifest.webmanifest`, `sw.js`, `icons/` | Home-screen app and offline support |
