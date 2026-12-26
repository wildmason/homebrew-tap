cask "better-tab" do
  version "0.1.10"
  sha256 "6940c6ba2ac60fae0b92c5ec16d57fd147ebd79fcd92d3fe0d35210a4471792d"

  url "https://downloads.wildmason.dev/better-tab/better-tab-#{version}-universal.zip"
  name "Better Tab"
  desc "Windows-style Alt+Tab window switcher"
  homepage "https://github.com/wildmason/better-tab"

  livecheck do
    url "https://downloads.wildmason.dev/better-tab/appcast.xml"
    strategy :sparkle do |items|
      items.find { |item| item.channel.nil? }&.short_version
    end
  end

  auto_updates true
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
