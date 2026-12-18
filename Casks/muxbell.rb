cask "muxbell" do
  version "1.0.3"
  sha256 "5134bd3e0f269e8952154da7bbc7aca797a029f7d7f7c23d568e037cdd6b8d44"

  url "https://muxbell.com/releases/Muxbell-#{version}.dmg"
  name "Muxbell"
  desc "Menu-bar bell and dashboard for tmux sessions"
  homepage "https://muxbell.com/"

  disable! date: "2026-12-18", because: :discontinued

  livecheck do
    url "https://muxbell.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Muxbell.app"

  uninstall quit: "com.vandov.Muxbell"

  zap trash: [
    "~/.config/muxbell",
    "~/.local/bin/muxbell",
    "~/.local/share/muxbell",
    "~/Library/Caches/com.vandov.Muxbell",
    "~/Library/Preferences/com.vandov.Muxbell.plist",
  ]

  caveats <<~EOS
    Your Muxbell license/trial is stored in the macOS keychain
    (com.vandov.Muxbell.license) and is intentionally not removed by brew.
  EOS
end
