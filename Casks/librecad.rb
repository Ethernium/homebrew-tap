cask "librecad" do
  version "2.2.1.6"
  sha256 "2c5049f5d38346b6152e5b000bb60060f3a2113484bba4bcb388cb690f275879"

  url "https://github.com/LibreCAD/LibreCAD/releases/download/v#{version}/LibreCAD-v#{version}-arm64.dmg",
      verified: "github.com/LibreCAD/LibreCAD/"
  name "LibreCAD"
  desc "2D CAD application"
  homepage "https://librecad.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64

  app "LibreCAD.app"

  zap trash: [
    "~/Library/Application Support/LibreCAD",
    "~/Library/Preferences/com.librecad.LibreCAD.plist",
    "~/Library/Saved Application State/com.yourcompany.LibreCAD.savedState",
  ]
end
