cask "abctab" do
  version "1.4.0"
  sha256 "06ddedceb0b37b4dcf60c91684aa8a4bccc86bb5f66111ee5265ddad793f6552"

  url "https://solocraft.app/downloads/AbcTab-#{version}.dmg"
  name "AbcTab"
  desc "Native macOS app and window switcher with first-letter jump"
  homepage "https://solocraft.app/abctab"

  livecheck do
    url "https://solocraft.app/downloads/abctab-appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "AbcTab.app"

  zap trash: [
    "~/Library/Application Support/app.solocraft.abctab",
    "~/Library/Caches/app.solocraft.abctab",
    "~/Library/HTTPStorages/app.solocraft.abctab",
    "~/Library/Preferences/app.solocraft.abctab.plist",
  ]
end
