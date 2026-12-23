cask "airwave" do
  version "1.0.6"
  sha256 "9685d54f1710f9280612818b6bb8e9d712a861991a6d00a9ebf2c947a58b1bde"

  url "https://github.com/fylzero/airwave-releases/releases/download/v#{version}/Airwave-macos-arm64.dmg"
  name "Airwave"
  desc "Real-time vocal DSP processor and virtual microphone"
  homepage "https://airwave.razorkode.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Airwave.app"

  zap trash: [
    "~/Library/Application Support/com.airwave.app",
    "~/Library/Caches/com.airwave.app",
    "~/Library/LaunchAgents/Airwave.plist",
    "~/Library/Preferences/com.airwave.app.plist",
    "~/Library/Saved Application State/com.airwave.app.savedState",
    "~/Library/WebKit/com.airwave.app",
  ]
end
