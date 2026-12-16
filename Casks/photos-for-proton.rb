cask "photos-for-proton" do
  version "1.6.0"
  sha256 "abfa42bee9c2d919a8213ec0c144b9181cb331db8ae34998ac5a95bd49dff267"

  url "https://github.com/gitakoos/photos-desktop/releases/download/v#{version}/Photos-for-Proton-macOS.dmg"
  name "Photos for Proton"
  desc "Unofficial desktop client for Proton Drive Photos"
  homepage "https://www.photosforproton.eu/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Photos for Proton.app"

  zap trash: [
    "~/Library/Application Support/eu.akoos.photos.desktop",
    "~/Library/Caches/eu.akoos.photos.desktop",
    "~/Library/HTTPStorages/eu.akoos.photos.desktop",
    "~/Library/Preferences/eu.akoos.photos.desktop.plist",
    "~/Library/WebKit/eu.akoos.photos.desktop",
  ]
end
