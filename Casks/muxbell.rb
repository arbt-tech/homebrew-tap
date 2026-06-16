cask "muxbell" do
  version "1.0.2"
  sha256 "06aa5bd33073b811abfb03fb1ff368ddbff2fcac3bc4055d86008488abfd1356"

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
