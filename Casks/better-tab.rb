cask "better-tab" do
  version "0.1.7"
  sha256 "3a4eef33bf5ab45488418560808a712c130d2ddc38bc5a28f18d9deaa4fbde5b"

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
