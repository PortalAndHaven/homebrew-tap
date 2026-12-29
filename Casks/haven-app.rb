cask "haven-app" do
  version "0.8.0"
  sha256 "d81adff1c32fd611daf17c87845ade1e3a8079e95e52a0918172016f7558bea9"

  url "https://github.com/PortalAndHaven/portal-and-haven/releases/download/v#{version}/Haven.dmg"
  name "Haven"
  desc "Keeps terminal sessions and coding agents running in the background"
  homepage "https://github.com/PortalAndHaven/portal-and-haven"

  livecheck do
    url "https://github.com/PortalAndHaven/portal-and-haven/releases/latest/download/haven-appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Haven.app"

  # Homebrew runs this script also at an upgrade. The script removes something only at an uninstall. It
  # runs before Haven quits, because it stops the uninstall while sessions still run.
  uninstall early_script: {
              executable: "#{appdir}/Haven.app/Contents/MacOS/Haven",
              args:       ["homebrew-uninstall"],
            },
            quit:         "nl.roodfruit.haven"

  zap trash: [
    "~/.haven",
    "~/Library/Application Support/Haven",
    "~/Library/Caches/CloudKit/nl.roodfruit.haven",
    "~/Library/Caches/nl.roodfruit.haven",
    "~/Library/Caches/nl.roodfruit.haven.daemon",
    "~/Library/HTTPStorages/nl.roodfruit.haven",
    "~/Library/HTTPStorages/nl.roodfruit.haven.binarycookies",
    "~/Library/Preferences/nl.roodfruit.haven.plist",
  ]
end
