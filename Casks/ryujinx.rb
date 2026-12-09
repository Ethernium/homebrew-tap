cask "ryujinx" do
  version "1.4.0"
  sha256 "93d324e89101a29c00b499e53798c6d0732e416e08aeaf76b5ca484497864e94"

  url "https://git.ryujinx.app/Ryubing/Ryujinx/releases/download/#{version}/ryujinx-#{version}-macos_universal.app.tar.gz"
  name "Ryujinx"
  desc "Open-source Nintendo Switch emulator"
  homepage "https://git.ryujinx.app/Ryubing/Ryujinx"

  livecheck do
    url "https://git.ryujinx.app/api/v1/repos/Ryubing/Ryujinx/releases"
    strategy :json do |json|
      json.map { |release| release["tag_name"]&.sub(/^v/i, "") }
    end
  end

  conflicts_with cask: "ryujinx-canary"
  depends_on macos: :monterey

  app "Ryujinx.app"

  zap trash: [
    "~/Library/Application Support/Ryujinx",
    "~/Library/Logs/Ryujinx",
    "~/Library/Preferences/org.ryujinx.Ryujinx.plist",
    "~/Library/Saved Application State/org.ryujinx.Ryujinx.savedState",
  ]
end
