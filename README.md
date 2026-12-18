# Homebrew tap for jot

Install [jot](https://github.com/benshanahan1/jot), a local Markdown editor for macOS, and its `jot` terminal command. Use a current version of Homebrew. Apple silicon and Intel Macs are supported.

```sh
brew install --cask benshanahan1/tap/jot
jot notes.md
```

Quit any existing copy first. If you installed jot manually, move the old app out of Applications before installing. Run `type -a jot` to check whether an older wrapper or the macOS `/usr/bin/jot` takes precedence. The current app is unnotarized, so macOS may block the first launch.

```sh
brew update
brew upgrade --cask benshanahan1/tap/jot
brew uninstall --cask benshanahan1/tap/jot
```

## Maintenance

The [jot release workflow](https://github.com/benshanahan1/jot/blob/main/.github/workflows/release.yml) publishes `Casks/jot.rb` after checking the two Mac disk images. Make changes in [jot’s cask generator](https://github.com/benshanahan1/jot/blob/main/scripts/homebrew-cask.sh) and follow the [release guide](https://github.com/benshanahan1/jot/blob/main/docs/releasing.md) to sync this tap.
