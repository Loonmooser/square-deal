# Square Deal

A calm, fair 8×8 block puzzle for iPhone, with no ads, revives, currencies, streaks or difficulty that changes based on how you play.

- **Play:** install the iPhone app (see [IPHONE-APP.md](IPHONE-APP.md)). The game isn't on the website; the site only hosts the parent's unlock page.
- **Themes:** Ocean and Forest, from the Menu.
- **Block colors (optional):** give every piece size (1 to 9 squares) its own color, picked on a color wheel or typed as RGB or hex. Menu → **Block colors**.
- **Fair deals:** pieces come from fixed odds, and every hand of three is checked to be fully placeable before it's dealt. The odds and rules are listed in the Menu.
- **Screen time (optional):** a daily limit with a parent PIN. When time runs out, the player can text a parent for more time, and the parent sends back a code from the unlock page (`docs/unlock.html`). See [SCREEN-TIME-SETUP.md](SCREEN-TIME-SETUP.md).

## Files

| File | What it is |
| --- | --- |
| `index.html` | The whole game: code, art, sound and music in one file |
| `docs/unlock.html` | Parent's page that turns a request into an unlock code. `docs/` is the only folder on the website (https://loonmooser.github.io/square-deal/unlock.html) |
| `manifest.webmanifest`, `sw.js`, `icons/` | Home-screen app and offline support |
