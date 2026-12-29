cask "portal-app" do
  version "0.9.0"
  sha256 "2ad436465393c949b7d66f602d51d12ea98fd10179b05171c21ea98bf7c4fad4"

  url "https://github.com/PortalAndHaven/portal-and-haven/releases/download/v#{version}/Portal.dmg"
  name "Portal"
  desc "Opens the terminal sessions that Haven keeps running"
  homepage "https://github.com/PortalAndHaven/portal-and-haven"

  livecheck do
    url "https://github.com/PortalAndHaven/portal-and-haven/releases/latest/download/portal-appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Portal.app"

  uninstall quit: "nl.roodfruit.portal"

  zap trash: [
    "~/Library/Application Support/Portal",
    "~/Library/Caches/nl.roodfruit.portal",
    "~/Library/HTTPStorages/nl.roodfruit.portal",
    "~/Library/HTTPStorages/nl.roodfruit.portal.binarycookies",
    "~/Library/Preferences/nl.roodfruit.portal.plist",
  ]
end
