cask "ghostsocket" do
  version "2.1.0"
  sha256 "8634aed54d6b1975eb0ec89518df74eb0be29c6eb7357f8cf778b64e291f6b2f"

  url "https://github.com/aysman/GhostSocket-releases/releases/download/v#{version}/GhostSocket-#{version}.dmg"
  name "GhostSocket"
  desc "Native macOS multi-protocol remote connection client (SSH, RDP, SFTP, Telnet, HTTP)"
  homepage "https://github.com/aysman/GhostSocket-releases"

  depends_on macos: :sonoma

  app "GhostSocket.app"

  postflight_steps do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "/Applications/GhostSocket.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/GhostSocket",
    "~/Library/Preferences/pl.aysman.GhostSocket.plist",
    "~/Library/Caches/pl.aysman.GhostSocket",
  ]
end
