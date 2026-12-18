# Arbiter Technologies Homebrew Tap

Bareview and Muxbell are discontinued. The casks remain here so people with
existing installations can uninstall them. Updating the tap leaves installed
apps and their data in place.

## [Muxbell](https://muxbell.com/) — menu-bar bell and dashboard for tmux sessions

```sh
brew uninstall --cask muxbell        # remove the app
brew uninstall --zap --cask muxbell  # also remove config/state (see caveats)
```

Your license/trial lives in the macOS keychain (`com.vandov.Muxbell.license`)
and is intentionally left in place by brew.

## [Bareview](https://bareview.app/) — minimal, focused macOS Markdown viewer

```sh
brew uninstall --cask bareview        # remove the app
brew uninstall --zap --cask bareview  # also remove preferences/caches
```
