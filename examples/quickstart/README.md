# Quickstart example

A synthetic report and the evidence bundle it cites, small enough to
read in full. Nothing here comes from a real run.

| File | What it is |
| --- | --- |
| report.md | A work report with four claims, each ending in one evidence marker |
| report-wrong.md | The same report with one count changed from 3 to 4 |
| bundle/notes.txt | The one file both reports cite |

The four claims in report.md each ask for a different check.

| Line | Marker | What crosscheck recomputes |
| --- | --- | --- |
| 5 | `exists notes.txt` | The file is present inside the bundle |
| 6 | `quote "changelog updated" in notes.txt` | The span appears word for word in the file |
| 7 | `count "^- " in notes.txt == 3` | Lines starting with a dash and a space, counted again |
| 8 | `sha256 notes.txt == 121cc6cb...` | The SHA-256 digest of the file on disk |

From the repository root, after `cargo build`, run both reports.

```console
$ ./target/debug/crosscheck verify examples/quickstart/report.md --bundle examples/quickstart/bundle
$ ./target/debug/crosscheck verify examples/quickstart/report-wrong.md --bundle examples/quickstart/bundle
```

The first exits 0 and the second exits 1, with line 7 printed as
CONTRADICTED. The repository README shows the full output of both.
Editing bundle/notes.txt changes the digest, so line 8 then comes out
contradicted in both reports.
