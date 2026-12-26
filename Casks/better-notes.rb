cask "better-notes" do
  version "0.1.1"
  sha256 "faa6bbca0e9cd4a2e04f1a6f80069448705d6131d351090875ea8e5f61b453eb"

  url "https://downloads.wildmason.dev/better-notes/better-notes-#{version}-universal.zip"
  name "Better Notes"
  desc "Text editor modelled on Windows Notepad"
  homepage "https://github.com/wildmason/better-notes"

  livecheck do
    url "https://downloads.wildmason.dev/better-notes/appcast.xml"
    strategy :sparkle do |items|
      items.find { |item| item.channel.nil? }&.short_version
    end
  end

  auto_updates true
  depends_on macos: :tahoe

  app "Better Notes.app"

  uninstall quit: "dev.wildmason.better-notes"

  zap trash: [
    "~/Library/Application Support/Better Notes",
    "~/Library/Preferences/dev.wildmason.better-notes.plist",
  ]
end
