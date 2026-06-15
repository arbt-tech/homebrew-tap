cask "bareview" do
  version "1.0.0"
  # sha256 is filled in by the first scripts/release.sh run.
  sha256 "e52be30f44f96feadeaf5def9844be35322118a9c768f095dd98024d407e02c5"

  url "https://bareview.app/releases/Bareview-#{version}.dmg"
  name "Bareview"
  desc "Minimal, focused Markdown viewer"
  homepage "https://bareview.app/"

  livecheck do
    url "https://bareview.app/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Bareview.app"

  uninstall quit: "app.bareview.Bareview"

  zap trash: [
    "~/Library/Caches/app.bareview.Bareview",
    "~/Library/HTTPStorages/app.bareview.Bareview",
    "~/Library/Preferences/app.bareview.Bareview.plist",
    "~/Library/Saved Application State/app.bareview.Bareview.savedState",
  ]
end
