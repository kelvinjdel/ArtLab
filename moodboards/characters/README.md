# Character mood board sources

These markdown files are the **live source** of the mood board page (`../index.html`).
The page fetches and renders them itself — **edit the markdown, refresh the browser, your
words are on the page.** No "tell Claude to re-sync" step anymore.

> The page must be served over **HTTP** to read the markdown (VS Code **Live Preview**, or
> any local server). Opening `index.html` as a `file://` won't load — you'll see a red note.

## Format (per file — keep the section headings exactly)

```
# Name

**Role:** ...                      <- italic subtitle on the name tile
**Accent:** #HEX → #HEX            <- name-tile gradient (two hex colors)

## Essence
One line. Wrap the punchy phrase in {curly braces} to make it crimson.

## Story
A full paragraph (or a few). Blank line = new paragraph. This is the main prose.

## Who he is
- bullet
- bullet

## Silhouette & wardrobe
- bullet

## Mood & expression
- bullet

## Scene companions
### First Companion
A short blurb paragraph.
### Second Companion
A short blurb paragraph.

## Palette
- Label | #HEX      <- only the #HEX is used (as a color block in the left strip)
- Label | #HEX
```

## Notes
- Inline formatting the renderer understands: `{crimson}`, `**bold**`, `*italic*`, `_italic_`.
- `<!-- comment -->` lines are ignored — used to leave you draft/prompt notes. Delete them
  as you finalize; they never show on the page.
- **Scene companions:** exactly two `###` entries. If one has no text yet, the card shows
  "(needs your words)".
- Sections are optional — leave one out and its block just doesn't render.

## Images (separate from text)
Reference images live in `../images/<name>/` (max 10 shown per character). Drop any-named
image files in, then run `../regen.ps1` to rebuild the manifest the page reads. Text and
images are independent — editing one never touches the other.
