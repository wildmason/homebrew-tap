cask "better-tab" do
  version "0.1.0"
  sha256 "c9466e8e36ee24add7a5e8e14c6cda824fc152f7422bf997ae7fd95f213f951e"

  url "https://downloads.wildmason.dev/better-tab/better-tab-#{version}-universal.zip",
      verified: "downloads.wildmason.dev/better-tab/"
  name "Better Tab"
  desc "Windows-style Alt+Tab window switcher"
  homepage "https://github.com/wildmason/better-tab"

  livecheck do
    skip "No version index; new versions ship through this cask"
  end

  depends_on macos: :tahoe

  app "Better Tab.app"

  uninstall launchctl: "dev.wildmason.better-tab.agent",
            quit:      "dev.wildmason.better-tab",
            signal:    ["TERM", "dev.wildmason.better-tab"]

  zap trash: [
    "~/Library/Application Support/better-tab",
    "~/Library/Preferences/dev.wildmason.better-tab.plist",
  ]
end
