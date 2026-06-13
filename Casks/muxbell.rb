cask "muxbell" do
  version "1.0.1"
  sha256 "def3b502222d6aad1d13f97246e24d238863a60fe556345a4bf8c5db9f4fc894"

  url "https://muxbell.com/releases/Muxbell-#{version}.dmg"
  name "Muxbell"
  desc "Menu-bar bell and dashboard for tmux sessions"
  homepage "https://muxbell.com/"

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
