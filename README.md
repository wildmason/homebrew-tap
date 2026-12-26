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

## better-bindings (cask)

```sh
brew install --cask wildmason/tap/better-bindings
```

Better Bindings makes macOS 26 and later answer to Windows keyboard shortcuts,
with rules of your own. It needs the Accessibility permission. The app updates
itself. `brew uninstall --cask better-bindings` also removes its login item;
add `--zap` to remove its settings too.

## better-notes (cask)

```sh
brew install --cask wildmason/tap/better-notes
```

Better Notes is a text editor for macOS 26 and later, modelled on Windows
Notepad. The app updates itself. `brew uninstall --zap --cask better-notes`
also removes its settings and any unsaved text.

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
