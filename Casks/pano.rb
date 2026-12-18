cask "pano" do
  version "1.4.1"
  sha256 "ee23eff9fa619a0ba974430f82a80fb1af1e308554d180b55d1990a12faf625f"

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
