cask "ghostsocket" do
  version "2.1.3"
  sha256 "3dcfd009c90437409b761291595187c512915086cb185fc0849f68e49f539fa0"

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
