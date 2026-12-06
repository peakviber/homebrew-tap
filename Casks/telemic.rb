cask "telemic" do
  version "0.8.1"
  sha256 "45dae8f06f53b6b307409de6362285bb3efb0e6f97325dcc400b48ecbf629eaf"

  url "https://github.com/peakviber/telemic/releases/download/v#{version}/Telemic-#{version}.dmg"
  name "Telemic"
  desc "Virtual microphone that streams audio from another computer"
  homepage "https://telemic.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :tahoe"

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
