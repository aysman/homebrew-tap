cask "ghostsocket" do
  version "2.1.4"
  sha256 "e31d196880f2c2e49a94d7bc14a4a6b62c15e2fb418d85b46c6af4f88006ed60"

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
