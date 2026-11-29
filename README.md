# Wildmason Homebrew Tap

Homebrew formulae for Wildmason command-line tools, and casks for Wildmason
macOS apps.

## better-tab (cask)

```sh
brew install --cask wildmason/tap/better-tab
```

Better Tab is a Windows-style Alt+Tab window switcher for macOS 26 and later:
one list of windows in most-recently-used order. Update it with
`brew upgrade --cask better-tab`. `brew uninstall --cask better-tab` also
removes its login item; add `--zap` to remove its settings too.

## safe-bundle

```sh
brew install wildmason/tap/safe-bundle
safe-bundle --version
```

`safe-bundle` is a local-first redaction and safe support bundle CLI.

## prosaic

```sh
brew install wildmason/tap/prosaic
prosaic --help
```

`prosaic` is a natural language generation CLI for rendering JSON-lines events.
The Homebrew formula currently targets the Linux x86_64 release archive; macOS
Homebrew support will be added once macOS archives are published. On macOS, use
`cargo install prosaic` for now.
