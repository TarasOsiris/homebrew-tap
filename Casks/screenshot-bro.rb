cask "screenshot-bro" do
  version "4.29,173"
  sha256 "ef4ec0bd9c1d5340d2bf727dd09918176e2887a23c38961d875f8d06b9214f58"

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
