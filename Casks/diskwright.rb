cask "diskwright" do
  version "1.14.0"
  sha256 "70e765abc21a560bde651ee77a74be6b93c83c61187bdf94ee2844c3ef59d4cc"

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
