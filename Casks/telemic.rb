cask "telemic" do
  version "0.8.0"
  sha256 "e60e69e109d94a45e20fe60966a0b61ca22065ddf90271ded01be673186a85e8"

  url "https://github.com/peakviber/telemic/releases/download/v#{version}/Telemic-#{version}.dmg"
  name "Telemic"
  desc "Virtual microphone that streams audio from another computer"
  homepage "https://github.com/peakviber/telemic"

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
