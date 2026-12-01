# Retry budget history report

The retry budget landed in two commits on top of the first one.

- CLAIM: the budget commit exists [evidence: commit 0d1b555197da]
- CLAIM: the first commit is in the history of the docs commit [evidence: ancestor c4d71fb82be3 of f01062a4eddd]
- CLAIM: the two later commits changed three files [evidence: diff c4d71fb82be3..f01062a4eddd files == 3]
- CLAIM: the docs commit touched the retry page [evidence: diff 0d1b555197da..f01062a4eddd touches docs/retry.md]
- CLAIM: the budget commit changed one file [evidence: diff c4d71fb82be3..0d1b555197da files == 1]
