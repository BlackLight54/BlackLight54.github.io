# modern-cv 0.10.0, vendored

`lib.typ` and `lang.toml` are copied from
[modern-cv](https://github.com/ptsouchlos/modern-cv) at tag `0.10.0`, the release
published on Typst Universe as `@preview/modern-cv:0.10.0`. The template is MIT
licensed; see `LICENSE`.

It is vendored because the CV needs three edits that the published package does
not have:

1. `lib.typ`: an entry in the author's `custom` list may carry content, such as
   an image, as its `icon`. Upstream accepts only a Font Awesome icon name. The
   CV uses this for the Web of Science, Scopus and DBLP logos.
2. `lang.toml`: the English `resume` string is "Curriculum Vitae" instead of
   "Résumé". The template uses it as the PDF title and as the footer label.
3. `lib.typ`: the contact rows in the header are not justified. The header has
   a fixed height, and justified line breaking spread the contact items over
   four rows in Source Sans 3, so the last row ran into the first heading.

To move to a newer release, copy the two files again and reapply the edits.
`diff` against the package in the Typst cache shows them.
