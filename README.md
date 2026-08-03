# alex2025

A countdown to Alex's birthday on **August 20**. No build step and no
dependencies — open `index.html` in a browser, or serve it from GitHub Pages.

## Adding photos

**On the live site — drag, drop, push.**

```
drop the photos in this folder  →  commit  →  push
```

Nothing else. Any filename, any of `.jpg` `.jpeg` `.png` `.webp` `.avif` `.gif`.
Leave the names exactly as they came off your phone. The published page asks the
GitHub API what's in the repo and shows whatever images it finds.

**Working offline or straight from disk?** Opened as a local file there's no repo
to ask, so double-click **`update-photos.bat`** after adding photos and refresh.
That writes the list into `photos.js`.

### How it actually finds them

A browser is not allowed to read a folder — `fetch('./')` is blocked on a local
file, and GitHub Pages answers a directory request with `index.html` rather than
a listing. So the page tries three things in order and uses the first that works:

| # | Method | When it works |
| - | ------ | ------------- |
| 1 | Asks the GitHub API for the repo's file list | Published site, public repo, online |
| 2 | Reads `photos.js` | Anywhere, if `update-photos` has been run |
| 3 | Guesses `1.jpg`, `2.png`, `3.webp` … | Last resort, no setup at all |

Method 3 stops after 8 numbers in a row come up empty, so don't leave gaps, and
it gives up past 24.

Method 1 is unauthenticated, so it's capped at 60 requests an hour per visitor.
Past that it quietly falls through to method 2 — which is the main reason it's
worth keeping `photos.js` committed even though you no longer need to run the
script for the live site.

### Shape and order

Photos are shuffled on every visit, so the page looks different each time. Set
`SHUFFLE_PHOTOS = false` in `index.html` to keep a fixed order instead.

Each frame takes the shape of its own photo — a landscape shot gets a wide frame
spanning two columns, a portrait gets a tall one. Nothing is cropped to fit.

## Editing the words

Near the top of the `<script>` block in `index.html`:

| Constant       | What it is                                      |
| -------------- | ----------------------------------------------- |
| `FACTS`        | The lines behind "More about Alex"              |
| `PUNS`         | The rotating line under the photos              |
| `BIRTHDAY_DAY` | Change the date (`BIRTHDAY_MONTH` is 0-indexed) |

On August 20 the countdown replaces itself with a greeting for the whole day,
then quietly starts counting toward next year on the 21st.
