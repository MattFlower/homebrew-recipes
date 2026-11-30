cask "tempest" do
  version "0.26.0"
  sha256 "4206ba45689bcff99c6420c5a36f86e684569418f1a0afca2c84c59f57f86aac"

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
