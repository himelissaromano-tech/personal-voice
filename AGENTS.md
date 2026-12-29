# Agent notes

## Tests before merging

GitHub Actions checks don't run (owner set the Actions budget to zero on purpose). Before merging, run `scripts/local-ci.sh` on the Mac mini; it must print LOCAL CI: PASS.

`swift test` needs full Xcode installed (the Command Line Tools alone do not include `xcstringstool`).
