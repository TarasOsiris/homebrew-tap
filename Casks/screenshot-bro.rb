cask "screenshot-bro" do
  version "4.30,174"
  sha256 "2c3f447694acc37b47b9dd6c6b68f8fd03d342c83b29a26f4dfe6063fce9651b"

  url "https://downloads.screenshotbro.app/ScreenshotBro-#{version.csv.first}-#{version.csv.second}.dmg"
  name "Screenshot Bro"
  desc "Design, localize and upload App Store and Google Play screenshots"
  homepage "https://screenshotbro.app/"

  livecheck do
    url "https://screenshotbro.app/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Screenshot Bro.app"

  zap trash: [
    "~/Library/Application Scripts/xyz.tleskiv.screenshot",
    "~/Library/Containers/xyz.tleskiv.screenshot",
  ]
end
