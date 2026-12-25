cask "diskwright" do
  version "1.13.0"
  sha256 "5c4ffdb96c39038119be4099c5a2b9bcad74b4b3745ac777cd4dafca2a269b04"

  url "https://license.diskwright.com/downloads/#{version}/DiskWright-#{version}.dmg",
      verified: "license.diskwright.com/downloads/"
  name "DiskWright"
  desc "Native macOS storage analyzer, Apple Silicon NVMe SSD health monitor, and AI-agent control plane"
  homepage "https://diskwright.com/"

  livecheck do
    url "https://license.diskwright.com/updates/v2/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "DiskWright.app"
  binary "#{appdir}/DiskWright.app/Contents/Helpers/diskwright"

  zap trash: [
    "~/Library/Application Support/DiskWright",
    "~/Library/Caches/com.bluebirdtec.diskwright",
    "~/Library/Preferences/com.bluebirdtec.diskwright.plist",
  ]
end
