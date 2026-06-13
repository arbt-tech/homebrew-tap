# Arbiter Technologies Homebrew Tap

Homebrew cask for [Muxbell](https://muxbell.com/) — a menu-bar bell and dashboard for tmux sessions.

## Install

```sh
brew install --cask arbt-tech/tap/muxbell
```

That's shorthand for tapping this repo (`github.com/arbt-tech/homebrew-tap`) and
installing the `muxbell` cask. The cask downloads the notarized DMG from
muxbell.com and verifies it against a pinned checksum.

## Updating

Muxbell updates itself in place via Sparkle, so the cask is marked
`auto_updates true`. `brew upgrade` will not fight the in-app updater; use
`brew upgrade --cask --greedy muxbell` only if you want brew to force the
cask's pinned version.

## Uninstall

```sh
brew uninstall --cask muxbell        # remove the app
brew uninstall --zap --cask muxbell  # also remove config/state (see caveats)
```

Your license/trial lives in the macOS keychain (`com.vandov.Muxbell.license`)
and is intentionally left in place by brew.
