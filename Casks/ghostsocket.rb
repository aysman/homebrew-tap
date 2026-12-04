cask "ghostsocket" do
  version "2.1.0"
  sha256 "d22944ecc98b71d0e369970af732dffa73c628c7f33984930133164501c9dc1f"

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
