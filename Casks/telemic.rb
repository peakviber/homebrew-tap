cask "telemic" do
  version "1.0.0"
  sha256 "228b9a0f21e8758599659582d5842f8d5cfc16d36cb277406ae73c37f2dd73ef"

  url "https://github.com/peakviber/telemic/releases/download/v#{version}/Telemic-#{version}.dmg"
  name "Telemic"
  desc "Virtual microphone that streams audio from another computer"
  homepage "https://telemic.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :tahoe

  app "Telemic.app"

  uninstall_postflight_steps do
    run "/usr/bin/killall",
        args:         ["coreaudiod"],
        sudo:         true,
        must_succeed: false
  end

  uninstall quit:   "com.peakviber.telemic",
            delete: [
              "/Library/Audio/Plug-Ins/HAL/RemoteMic.driver",
              "/Library/Audio/Plug-Ins/HAL/Telemic.driver",
            ]

  zap trash: [
    "~/Library/Application Support/Telemic",
    "~/Library/Caches/com.peakviber.telemic",
    "~/Library/HTTPStorages/com.peakviber.telemic",
    "~/Library/Preferences/com.peakviber.telemic.plist",
    "~/Library/Saved Application State/com.peakviber.telemic.savedState",
  ]
end
