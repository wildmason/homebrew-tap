cask "better-notes" do
  version "0.1.0"
  sha256 "9f87525937fe3bb0b0a6a9a845f9907d9d1a91c37e245a3dabea816c42f82dc0"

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
