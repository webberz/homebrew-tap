cask "pano" do
  version "1.4.0"
  sha256 "bbd0f4e9f9a7141988ead6474d6880b3b97e0bd129fe88413bc4970c87ed33b5"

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
