cask "diskwright" do
  version "1.11.0"
  sha256 "820142ff7631128d580df4460685ab4e94ed4e8670de2918a0b5c6a889050584"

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
