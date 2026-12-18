# Arbiter Technologies Homebrew Tap

Homebrew casks for Arbiter Technologies' macOS apps. Each cask downloads the
notarized DMG from the app's own site (`github.com/arbt-tech/homebrew-tap` is
shorthand `arbt-tech/tap`) and verifies it against a pinned checksum. Casks for apps
that update themselves via Sparkle use `auto_updates true`. To force the tap's
pinned version of an available cask, use `brew upgrade --cask --greedy <cask>`.

## [Muxbell](https://muxbell.com/) — menu-bar bell and dashboard for tmux sessions

```sh
brew install --cask arbt-tech/tap/muxbell

brew uninstall --cask muxbell        # remove the app
brew uninstall --zap --cask muxbell  # also remove config/state (see caveats)
```

Your license/trial lives in the macOS keychain (`com.vandov.Muxbell.license`)
and is intentionally left in place by brew.

## [Bareview](https://bareview.app/) — minimal, focused macOS Markdown viewer

Bareview has been discontinued. New installs are disabled. Updating the tap
leaves existing copies and preferences in place. To remove an installed copy,
choose one of the following commands.

```sh
brew uninstall --cask bareview        # remove the app
brew uninstall --zap --cask bareview  # also remove preferences/caches
```
