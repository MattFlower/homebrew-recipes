cask "tempest" do
  version "0.25.0"
  sha256 "8634413ded5314542940a44db4395ee60f89cb04d6e540c01c30f3ff046c9c1c"

  url "https://github.com/MattFlower/tempest/releases/download/v#{version}/Tempest.dmg"
  name "Tempest"
  desc "macOS developer tool for AI-assisted coding"
  homepage "https://gotempest.net"

  depends_on macos: ">= :ventura"

  app "Tempest.app"
  binary "#{appdir}/Tempest.app/Contents/Resources/app/bun/tempest"

  zap trash: [
    "~/Library/Application Support/com.tempest.app",
    "~/Library/Preferences/com.tempest.app.plist",
    "~/Library/Caches/com.tempest.app",
  ]
end
