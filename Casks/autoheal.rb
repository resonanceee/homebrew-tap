cask "autoheal" do
  version "0.9.1"
  sha256 "5abad524c7fcd5d8f22e6aa00b84c818abd5a480053c928931a0a21d035af5d1"

  url "https://github.com/resonanceee/autoheal-app/releases/download/v#{version}/Autoheal-#{version}.dmg"
  name "Autoheal"
  desc "Fixes everyday computer problems and asks before every change"
  homepage "https://autoheal.app/"

  livecheck do
    url "https://autoheal.app/version.json"
    strategy :json do |json|
      json.dig("macos", "version")
    end
  end

  auto_updates true
  depends_on :macos

  app "Autoheal.app"

  uninstall launchctl: "com.autoheal.service",
            quit:      "com.autoheal.app",
            delete:    [
              "/Library/LaunchDaemons/com.autoheal.service.plist",
              "/Library/PrivilegedHelperTools/autoheal",
              "/var/log/autoheal.log",
              "/var/run/autoheal",
            ]

  zap trash: [
    "/Library/Application Support/Autoheal",
    "~/Library/Application Support/com.autoheal.app",
    "~/Library/Caches/com.autoheal.app",
    "~/Library/HTTPStorages/com.autoheal.app",
    "~/Library/HTTPStorages/com.autoheal.app.binarycookies",
    "~/Library/Preferences/com.autoheal.app.plist",
    "~/Library/Saved Application State/com.autoheal.app.savedState",
    "~/Library/WebKit/com.autoheal.app",
  ]
end
