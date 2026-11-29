# Syncra Studio Homebrew tap

```sh
brew install --cask syncra-studio/tap/brigadier
```

[Brigadier](https://github.com/syncra-studio/brigadier) runs your coding CLIs as one team on
your Mac. macOS 14 or later, Apple silicon or Intel, each its own download. The app updates itself
once installed; `brew upgrade --cask --greedy brigadier` updates it from Homebrew.

Uninstall with `brew uninstall --cask brigadier`, which also stops its background service; `brew uninstall --zap --cask brigadier` also
removes its caches and settings, but never `~/Library/Application Support/Brigadier`, which holds
your sessions.
