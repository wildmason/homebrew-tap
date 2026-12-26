cask "better-bindings" do
  version "0.1.1"
  sha256 "1083e583c4676bdfb400786f1036dfbc11310e6ea1df6b321a7cff956f81169c"

  url "https://downloads.wildmason.dev/better-bindings/better-bindings-#{version}-universal.zip"
  name "Better Bindings"
  desc "Windows keyboard shortcuts, with rules of your own"
  homepage "https://github.com/wildmason/better-bindings"

  livecheck do
    url "https://downloads.wildmason.dev/better-bindings/appcast.xml"
    strategy :sparkle do |items|
      items.find { |item| item.channel.nil? }&.short_version
    end
  end

  auto_updates true
  depends_on macos: :tahoe

  app "Better Bindings.app"

  uninstall launchctl: "dev.wildmason.better-bindings.agent",
            quit:      "dev.wildmason.better-bindings",
            signal:    ["TERM", "dev.wildmason.better-bindings"]

  zap trash: [
    "~/Library/Application Support/better-bindings",
    "~/Library/Preferences/dev.wildmason.better-bindings.plist",
  ]
end
