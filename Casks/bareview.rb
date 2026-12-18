cask "bareview" do
  version "1.0.0"
  # sha256 is filled in by the first scripts/release.sh run.
  sha256 "2489ff69a8084c7198bba20d1d062ed7b40395571ba60f185cf823c988757e09"

  url "https://bareview.app/releases/Bareview-#{version}.dmg"
  name "Bareview"
  desc "Minimal, focused Markdown viewer"
  homepage "https://bareview.app/"

  disable! date: "2026-12-18", because: :discontinued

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
