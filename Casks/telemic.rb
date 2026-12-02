cask "telemic" do
  version "0.7.2"
  sha256 "56828001e5c3b85f568fad39fd87d7bbda191956ea041317ad4c9c7db8db6922"

  url "https://github.com/peakviber/telemic/releases/download/v#{version}/Telemic-#{version}.dmg"
  name "Telemic"
  desc "Virtual microphone that streams audio from another computer"
  homepage "https://github.com/peakviber/telemic"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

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
