# 🫣 Peekaboo

**Flashcards that peek back.** A tiny, playful flashcard app for learning any topic. Make a deck, peek at the answer, and let Peekaboo bring back the cards you keep forgetting.

No build step, no dependencies, no backend. It's a single `index.html` file.

## Features

- **Decks as little theatre tickets**, each with your own emoji and name
- **Theatre-curtain cards**: the answer hides behind red velvet curtains that slide open when you tap
- **Study mode**: mark cards "Got it" or "Show me again"; missed cards return in the same session
- **Mastery tracking**: cards level up when you get them right, and reset when you miss them
- **Quiz mode**: multiple-choice questions with a score
- **Daily streak** counter
- **Bulk add**: paste many cards at once as `question :: answer`, one per line
- **Import / export** decks as JSON text
- **Dark mode** (follows your system, with a manual toggle)
- **Keyboard shortcuts** and a responsive, mobile-friendly layout
- Saves automatically in your browser (`localStorage`)

## Run it

**Option 1: just open it.** Double-click `index.html`.

**Option 2: local server** (recommended):

```bash
# Python
python3 -m http.server 8000

# or Node
npx serve .
```

Then open <http://localhost:8000>.

> Fonts load from Google Fonts, so you need an internet connection for the full look. Offline, it falls back to system fonts.

## Deploy

**GitHub Pages**
1. Push this folder to a GitHub repo.
2. Go to **Settings → Pages**.
3. Under **Source**, choose the `main` branch and the `/ (root)` folder, then save.
4. Your site will be live at `https://<your-username>.github.io/<repo-name>/`.

**Netlify / Vercel / Cloudflare Pages**: drag and drop the folder, or connect the repo. No build command, and the publish directory is `/`.

## Keyboard shortcuts (study mode)

| Key | Action |
| --- | --- |
| `Space` / `Enter` | Peek at the answer |
| `→` | Got it |
| `←` | Show me again |

## Import format

Exported decks look like this, and you can write your own to import:

```json
[
  {
    "name": "Capitals",
    "emoji": "🌍",
    "cards": [
      { "q": "Capital of France?", "a": "Paris" },
      { "q": "Capital of Japan?", "a": "Tokyo" }
    ]
  }
]
```

## Customize

Colors live at the top of the `<style>` block in `index.html`:

```css
:root {
  --bg: #241040;    /* night sky */
  --pink: #ff8fc7;
  --red: #e0283e;   /* curtains */
  --lilac: #d4c1ff;
  --glow: #ffe9a8;  /* marquee bulbs */
}
```

Fonts: [DynaPuff](https://fonts.google.com/specimen/DynaPuff) and [Quicksand](https://fonts.google.com/specimen/Quicksand).

## Notes

- Your data stays in your browser. It doesn't sync across devices, so use **Export** to back up or move decks.
- Clearing site data in your browser will erase your decks.

## Ideas for next steps

- Spaced repetition with review dates
- Deck sharing via link
- CSV import
- Sound effects and confetti on finishing a deck

## License

MIT. Do whatever you like, and a credit is appreciated.
