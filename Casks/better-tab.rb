cask "better-tab" do
  version "0.1.4"
  sha256 "3e553a9102d8fcc3541f0818f3274553c96c9f288de104813df32ed061ca1a3c"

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
