cask "shipyard" do
  version "1.23.0"
  sha256 "ae65d6979a8dcb52e75fb56ecb5f77295b166cdb0538c0576222004fc9b5d643"

  url "https://github.com/fylzero/shipyard/releases/download/v#{version}/Shipyard-macos-arm64.dmg"
  name "Shipyard"
  desc "Git client"
  homepage "https://github.com/fylzero/shipyard"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on :macos

  app "Shipyard.app"

  zap trash: [
    "~/Library/Application Support/com.shipyard.app",
    "~/Library/Caches/com.shipyard.app",
    "~/Library/Preferences/com.shipyard.app.plist",
    "~/Library/Saved Application State/com.shipyard.app.savedState",
    "~/Library/WebKit/com.shipyard.app",
  ]
end
