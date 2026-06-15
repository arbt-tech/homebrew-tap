# Arbiter Technologies Homebrew Tap

Homebrew casks for Arbiter Technologies' macOS apps. Each cask downloads the
notarized DMG from the app's own site (`github.com/arbt-tech/homebrew-tap` is
shorthand `arbt-tech/tap`) and verifies it against a pinned checksum. Both apps
update themselves in place via Sparkle, so the casks are marked
`auto_updates true` — `brew upgrade` will not fight the in-app updater; use
`brew upgrade --cask --greedy <cask>` only to force the cask's pinned version.

## [Muxbell](https://muxbell.com/) — menu-bar bell and dashboard for tmux sessions

```sh
brew install --cask arbt-tech/tap/muxbell

brew uninstall --cask muxbell        # remove the app
brew uninstall --zap --cask muxbell  # also remove config/state (see caveats)
```

Your license/trial lives in the macOS keychain (`com.vandov.Muxbell.license`)
and is intentionally left in place by brew.

## [Bareview](https://bareview.app/) — minimal, focused macOS Markdown viewer

```sh
brew install --cask arbt-tech/tap/bareview

brew uninstall --cask bareview        # remove the app
brew uninstall --zap --cask bareview  # also remove preferences/caches
```
