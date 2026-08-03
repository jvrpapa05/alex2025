# alex2025

A countdown to Alex's birthday on **August 20**. No build step and no
dependencies — open `index.html` in a browser, or serve it from GitHub Pages.

## Adding photos

1. Drop the pictures into this folder. Any name, any of these formats:
   `.jpg` `.jpeg` `.png` `.webp` `.avif` `.gif`
2. Double-click **`update-photos.bat`**.
3. Refresh the page.

That's it. The filenames don't matter — leave them exactly as they came off your
phone.

**Why the extra step?** A page opened straight from disk, or hosted on GitHub
Pages, has no way to list the contents of a folder. Nothing tells it that
`IMG_4021.jpg` exists. So `update-photos` looks in the folder for you and writes
the list into `photos.js`, which the page reads on load.

### Order

Photos are shuffled on every visit, so the page looks a little different each
time you open it.

To pin them to a fixed order instead, set `SHUFFLE_PHOTOS = false` in
`index.html` and arrange the lines in `photos.js` however you like. Re-running
`update-photos` keeps that arrangement — it only drops photos you've deleted and
appends ones you've added.

### If you'd rather not run anything

The page falls back to guessing numbered filenames when `photos.js` is missing.
Name the files `1.jpg`, `2.png`, `3.webp` … and they'll be found without the
script. It stops looking after 8 numbers in a row come up empty, so don't leave
gaps, and it gives up past 24.

## Editing the words

Near the top of the `<script>` block in `index.html`:

| Constant       | What it is                                      |
| -------------- | ----------------------------------------------- |
| `FACTS`        | The lines behind "More about Alex"              |
| `PUNS`         | The rotating line under the photos              |
| `BIRTHDAY_DAY` | Change the date (`BIRTHDAY_MONTH` is 0-indexed) |

On August 20 the countdown replaces itself with a greeting for the whole day,
then quietly starts counting toward next year on the 21st.
