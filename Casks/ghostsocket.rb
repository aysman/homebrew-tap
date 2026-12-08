cask "ghostsocket" do
  version "2.1.2"
  sha256 "664577a7c35bab9aa83748f0d665fedf1167ede98790d74921ce45e5fea32316"

  url "https://github.com/aysman/GhostSocket-releases/releases/download/v#{version}/GhostSocket-#{version}.dmg"
  name "GhostSocket"
  desc "Native macOS multi-protocol remote connection client (SSH, RDP, SFTP, Telnet, HTTP)"
  homepage "https://github.com/aysman/GhostSocket-releases"

  depends_on macos: :sonoma

  app "GhostSocket.app"

  zap trash: [
    "~/Library/Application Support/GhostSocket",
    "~/Library/Preferences/pl.aysman.GhostSocket.plist",
    "~/Library/Caches/pl.aysman.GhostSocket",
  ]
end
