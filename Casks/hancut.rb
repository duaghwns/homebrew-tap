cask "hancut" do
  version "0.1.17"
  sha256 "be77e01a171e3926c2f6f9a8bfa978b10d98abc188b40224f4a47add42130a3a"

  url "https://github.com/duaghwns/hancut-releases/releases/download/v#{version}/Hancut-macos-arm64.zip"
  name "Hancut"
  name "한컷"
  desc "Photo culling app that groups similar shots and picks the best one"
  homepage "https://github.com/duaghwns/hancut-releases"

  depends_on arch: :arm64
  depends_on formula: "exiftool"
  depends_on macos: :monterey

  app "Hancut.app"

  # Apple 공증(notarization)을 받지 않은 앱이라, 설치 후 격리 속성을 지워 바로 열리게 한다
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Hancut.app"]
  end

  zap trash: [
    "~/Library/Application Support/Hancut",
    "~/Library/Caches/Hancut",
    "~/Library/Logs/Hancut",
    "~/Library/Preferences/com.hancut.Hancut.plist",
  ]
end
