cask "conduit" do
  version "0.1.0"
  sha256 "0e70615020006db2cc048366ce488208bf0b1875f75d0f757e8f1dc455cece6e"

  url "https://github.com/fylzero/conduit/releases/download/v#{version}/Conduit-macos-arm64.dmg"
  name "Conduit"
  desc "Android file transfer over USB"
  homepage "https://github.com/fylzero/conduit"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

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
