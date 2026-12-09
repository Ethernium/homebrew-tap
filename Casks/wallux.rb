cask "wallux" do
  version "2.14.0"
  sha256 "573ad2338e0b9217110bb61de9b5d342c3e6249bd93f1c942d7740d40723b321"

  url "https://api.wallux.app/updates/Wallux-#{version}.dmg"
  name "Wallux"
  desc "Live desktop and lock screen wallpaper manager"
  homepage "https://wallux.app/"

  livecheck do
    url "https://api.wallux.app/updates/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Wallux.app"

  zap trash: [
    "~/Library/Application Support/boosung.wallux",
    "~/Library/Application Support/Wallux",
    "~/Library/Caches/boosung.wallux",
    "~/Library/Caches/WalluxAssets",
    "~/Library/HTTPStorages/boosung.wallux",
    "~/Library/Preferences/boosung.wallux.plist",
    "~/Library/WebKit/boosung.wallux",
  ]
end
