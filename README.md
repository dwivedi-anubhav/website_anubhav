# Anubhav Dwivedi — research website

Static academic website for GitHub Pages. No build tools, external fonts, or third-party JavaScript dependencies are required.

## Local preview

From this directory:

```sh
python3 -m http.server 8000 --bind 127.0.0.1
```

Open http://127.0.0.1:8000. Stop the server with Ctrl+C. This does not publish changes.

## Editing

- `index.html`: biography, research, selected publications, news, teaching, and contact details.
- `styles.css`: responsive desktop/mobile layout and print styles.
- `movies.js`: automatic muted looping playback, with a pause control. Pauses offscreen or in a hidden tab and respects reduced-motion preferences.
- `media/`: original slide 7 MP4s and a compressed side-by-side loop. Both fields share one video timeline for exact synchronization. The page only loads the combined loop and its small poster.
- `_config.yml`: GitHub Pages metadata and exclusions.
- `CV_Anubhav_Dwivedi.pdf`: current downloadable CV (approved November 2026 application version).
- Original scientific images are preserved. Figure links open the full-resolution originals.

News reports confirmed milestones. Keep submitted manuscripts, proposed courses, and future research clearly distinguished from completed work. Check the CV for dated statuses before a later release.

## Publishing

Preview and review changes first. Publishing requires pushing reviewed changes to the repository's configured GitHub Pages branch. Confirm the existing Pages configuration rather than initializing a new repository or changing deployment settings.

The legacy `CV_AD_Austin.pdf` remains in the repository for history but is no longer linked and is excluded from the Jekyll site build.
