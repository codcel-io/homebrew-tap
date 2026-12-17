# Codcel Homebrew tap

```bash
brew install codcel-io/tap/codcel
brew upgrade codcel        # later, to update
```

This installs the `codcel` CLI from the releases of
[codcel-io/codcel-cli](https://github.com/codcel-io/codcel-cli), on macOS (Apple silicon and Intel)
and Linux (x86_64 and arm64). Documentation: [docs.codcel.io/cli](https://docs.codcel.io/cli/).

Report problems in [codcel-io/codcel-cli](https://github.com/codcel-io/codcel-cli/issues).

## Releasing a new version

After the GitHub release `v<version>` exists on codcel-io/codcel-cli:

```bash
./scripts/update-formula.sh <version>
brew install --build-from-source ./Formula/codcel.rb && brew test codcel
git add Formula/codcel.rb && git commit -m "codcel <version>" && git push
```

## License

The formula and scripts in this repository are available under the MIT license (see `LICENSE`).
The `codcel` binaries are proprietary software of Codcel; their use is governed by the license
terms at [codcel.io](https://codcel.io).
