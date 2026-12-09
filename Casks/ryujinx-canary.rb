cask "ryujinx-canary" do
  version "1.4.5"
  sha256 "4c9e1f2d5bc9abfea7ba271a14e7d88dd3e0ba3de6fcc66dd1c5d63831af02db"

  url "https://git.ryujinx.app/Ryubing/Canary/releases/download/#{version}/ryujinx-canary-#{version}-macos_arm64.app.tar.gz"
  name "Ryujinx Canary"
  desc "Open-source Nintendo Switch emulator (Canary build)"
  homepage "https://git.ryujinx.app/Ryubing/Canary"

  livecheck do
    url "https://git.ryujinx.app/api/v1/repos/Ryubing/Canary/releases"
    strategy :json do |json|
      json.map { |release| release["tag_name"]&.sub(/^v/i, "") }
    end
  end

  conflicts_with cask: "ryujinx"
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Ryujinx.app"

  zap trash: [
    "~/Library/Application Support/Ryujinx",
    "~/Library/Logs/Ryujinx",
    "~/Library/Preferences/org.ryujinx.Ryujinx.plist",
    "~/Library/Saved Application State/org.ryujinx.Ryujinx.savedState",
  ]
end
