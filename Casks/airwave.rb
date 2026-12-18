cask "airwave" do
  version "1.0.5"
  sha256 "008abc91cd30d05897cf134e3a0789db44f3e4752ab93a3f63b72ddb6b10a331"

  url "https://github.com/fylzero/airwave-releases/releases/download/v#{version}/Airwave-macos-arm64.dmg"
  name "Airwave"
  desc "Real-time vocal DSP processor and virtual microphone"
  homepage "https://philiptheobald.com/projects#airwave"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :monterey"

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
