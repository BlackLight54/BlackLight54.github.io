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

## Publishing

The PDF is not committed. The [CV workflow](.github/workflows/cv.yml) builds it
on every pull request and attaches it to the run, so a change can be read
before it is merged. On `main` the workflow also publishes `index.html`,
`short_cv.txt` and the PDF to GitHub Pages. The Pages source of the repository
is set to "GitHub Actions" for this.

The footer of the CV shows the month it was built in. To refresh it without a
change, run the workflow by hand from the Actions tab.

## Files

| Path | Contents |
| --- | --- |
| `cv.typ` | The CV. |
| `short_cv.txt` | The short biography. |
| `index.html` | The landing page. |
| `profile.jpg`, `icons/` | The photo and the three logos in the CV header. |
| `vendor/modern-cv/` | The CV template, with three local edits. |
| `scripts/build.sh` | The build. |
| `.github/workflows/cv.yml` | Build and publishing in CI. |

## Third-party material

- **Template.** [modern-cv](https://github.com/ptsouchlos/modern-cv) 0.10.0, MIT
  licensed. [`vendor/modern-cv/README.md`](vendor/modern-cv/README.md) lists the
  three edits.
- **Logos.** The Clarivate, Scopus and dblp marks in `icons/` are the paths from
  [Simple Icons](https://simpleicons.org/) 16.39.0 (CC0), with the `viewBox`
  cropped to the mark. The logos are trademarks of their owners.
- **Fonts.** Downloaded at build time and not stored here: Source Sans 3
  (3.052R) for the text, Roboto (3.016) for the name and Font Awesome Free
  7.0.0 for the icons. All three are under the SIL Open Font License 1.1.
