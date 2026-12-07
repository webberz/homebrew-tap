cask "pano" do
  version "1.3.2"
  sha256 "57c9a8fbd0ce393fb39b32843753ba53adf489f066dd759b28dfd89e65477d6f"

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
