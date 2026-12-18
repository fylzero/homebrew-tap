cask "airwave" do
  version "1.0.4"
  sha256 "3e9c334bdf089f8e26a27ee092024fa69c0b28b103b59b57cec43175013f5247"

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
