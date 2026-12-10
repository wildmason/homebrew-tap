cask "better-tab" do
  version "0.1.2"
  sha256 "003feb7bf8980d2733c7451a31f7d342b976b1fcc24220800e91d9926500f361"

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
