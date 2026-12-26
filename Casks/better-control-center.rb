cask "better-control-center" do
  version "0.1.0"
  sha256 "e77e78d14a84870b641826c55bf8dbc820d4e2d71e2b01bcdae5e46da43de5aa"

  url "https://downloads.wildmason.dev/better-control-center/better-control-center-#{version}-universal.zip"
  name "Better Control Center"
  desc "Installs, updates and opens the Wildmason apps"
  homepage "https://github.com/wildmason/better-control-center"

  livecheck do
    url "https://downloads.wildmason.dev/better-control-center/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :tahoe

  app "Better Control Center.app"

  uninstall quit: "dev.wildmason.better-control-center"

  zap trash: [
    "~/Library/Caches/dev.wildmason.better-control-center",
    "~/Library/HTTPStorages/dev.wildmason.better-control-center",
    "~/Library/Preferences/dev.wildmason.better-control-center.plist",
    "~/Library/WebKit/dev.wildmason.better-control-center",
  ]
end
