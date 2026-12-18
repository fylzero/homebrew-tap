cask "conduit" do
  version "1.1.0"
  sha256 "c8f7468815824c87b99fef5a10c5dd950ca0c2f5faa179135694c807436a9c2c"

  url "https://github.com/fylzero/conduit-releases/releases/download/v#{version}/Conduit-macos-arm64.dmg"
  name "Conduit"
  desc "Android file transfer over USB and WiFi"
  homepage "https://conduit.razorkode.com"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "Conduit.app"

  zap trash: [
    "~/Library/Application Support/com.conduit.app",
    "~/Library/Caches/com.conduit.app",
    "~/Library/LaunchAgents/Conduit.plist",
    "~/Library/Preferences/com.conduit.app.plist",
    "~/Library/Saved Application State/com.conduit.app.savedState",
    "~/Library/WebKit/com.conduit.app",
  ]
end
