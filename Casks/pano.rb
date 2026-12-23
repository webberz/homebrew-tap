cask "pano" do
  version "1.5.0"
  sha256 "9a17d45c616717b94f55987daad4073f7c9232875ad3f4fafb2047beec27a404"

  url "https://updates.getpano.app/stable/#{version}/Pano-#{version}.dmg"
  name "Pano"
  desc "Clipboard manager that warns before pasting copied commands"
  homepage "https://getpano.app/"

  livecheck do
    url "https://updates.getpano.app/stable/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :monterey

  app "Pano.app"

  uninstall quit: "ch.webberz.pano"

  zap launchctl: "Pano",
      trash:     [
        "~/Library/Application Support/ch.webberz.pano",
        "~/Library/Caches/ch.webberz.pano",
        "~/Library/LaunchAgents/Pano.plist",
        "~/Library/Preferences/ch.webberz.pano.plist",
        "~/Library/WebKit/ch.webberz.pano",
      ]
end
