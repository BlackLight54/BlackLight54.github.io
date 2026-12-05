# CV and home page

Source of <https://blacklight54.github.io/>: a landing page, a short biography
and the academic CV, which is written in [Typst](https://typst.app/).

## Build

```sh
mise install        # installs the Typst version pinned in mise.toml
scripts/build.sh    # writes CV_Martin_Farkas.pdf
```

The script downloads the fonts once into `.cache/fonts`, checks them against
pinned checksums and compiles with system fonts ignored, so the PDF comes out
the same on every machine. It fails when Typst reports a warning, because
Typst replaces a missing font silently otherwise.

## Files

| Path | Contents |
| --- | --- |
| `cv.typ` | The CV. |
| `short_cv.txt` | The short biography. |
| `index.html` | The landing page. |
| `profile.jpg`, `icons/` | The photo and the three logos in the CV header. |
| `vendor/modern-cv/` | The CV template, with two local edits. |
| `scripts/build.sh` | The build. |

## Third-party material

- **Template.** [modern-cv](https://github.com/ptsouchlos/modern-cv) 0.10.0, MIT
  licensed. [`vendor/modern-cv/README.md`](vendor/modern-cv/README.md) lists the
  two edits.
- **Logos.** The Clarivate, Scopus and dblp marks in `icons/` are the paths from
  [Simple Icons](https://simpleicons.org/) 16.39.0 (CC0), with the `viewBox`
  cropped to the mark. The logos are trademarks of their owners.
- **Fonts.** Downloaded at build time and not stored here: Font Awesome Free
  7.0.0 (SIL OFL 1.1) for the icons. The text is set in Libertinus Serif, which
  is built into Typst.
