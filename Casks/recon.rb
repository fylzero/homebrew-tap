cask "recon" do
  version "1.22.0"
  sha256 "504189c9dde8a80c69e980f3e71b0039e44da9795785472bbdeefcc4784e8502"

  url "https://github.com/fylzero/recon/releases/download/v#{version}/Recon-macos-arm64.dmg"
  name "Recon"
  desc "Database management application"
  homepage "https://github.com/fylzero/recon"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on :macos

  app "Recon.app"

  zap trash: [
    "~/Library/Application Support/com.recon.app",
    "~/Library/Caches/com.recon.app",
    "~/Library/Preferences/com.recon.app.plist",
    "~/Library/Saved Application State/com.recon.app.savedState",
    "~/Library/WebKit/com.recon.app",
  ]
end
