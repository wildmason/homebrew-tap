cask "better-tab" do
  version "0.1.1"
  sha256 "4740131f9448c6618344144e1e9917c41742b6c07c6bcc861dafa0fae2ab3825"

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
