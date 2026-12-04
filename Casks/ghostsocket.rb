cask "ghostsocket" do
  version "2.1.0"
  sha256 "afba8cade2feb3cd05bedcfc232eae5fc36dfe3cb376e5918dfa0a1098601677"

  url "https://github.com/aysman/GhostSocket-releases/releases/download/v#{version}/GhostSocket-#{version}.dmg",
      verified: "github.com/aysman/GhostSocket-releases/"
  name "GhostSocket"
  desc "Native macOS multi-protocol remote connection client (SSH, RDP, SFTP, Telnet, HTTP)"
  homepage "https://github.com/aysman/GhostSocket-releases"

  depends_on macos: ">= :sonoma"

  app "GhostSocket.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/GhostSocket.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/GhostSocket",
    "~/Library/Preferences/ro.cremenescu.GhostSocket.plist",
    "~/Library/Caches/ro.cremenescu.GhostSocket",
  ]
end
