cask "airothy" do
  version "1.1.1"
  sha256 "36e36ba8b76559b532e975890044243f79912ba6f091a76dcbfde408124b5daf"

  url "https://github.com/easterve/airothy-releases/releases/download/v#{version}/Airothy-for-Mac-#{version}.dmg",
      verified: "github.com/easterve/airothy-releases/"
  name "Airothy"
  name "Airothy for Mac"
  desc "Use your iPhone or iPad as a wireless trackpad and keyboard for your Mac"
  homepage "https://airothy.com/"

  livecheck do
    url "https://raw.githubusercontent.com/easterve/airothy-releases/main/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: ">= :sequoia"

  app "Airothy for Mac.app"

  uninstall quit: "com.easterve.AirothyServer"

  zap trash: [
    "~/Library/Caches/com.easterve.AirothyServer",
    "~/Library/HTTPStorages/com.easterve.AirothyServer",
    "~/Library/Preferences/com.easterve.AirothyServer.plist",
  ]
end
