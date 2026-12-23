cask "screenshot-bro" do
  version "4.31,178"
  sha256 "08ab2d702cdc255fd267e68abd16aff76e0532bda9df598f8af05412e936e902"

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
