# The Homebrew cask for Tempest, written to the tap as Casks/tempest.rb by
# the release workflow, which fills in the version, the SHA-256 of
# Tempest.dmg and the repository whose releases hold the disk image.
#
# Earlier versions (the Electrobun app) put a shim at bin/tempest from a
# postflight block, because that bundle unpacked itself on first launch.
# This bundle has the real binary in it from the moment it is installed, so
# a `binary` stanza is enough; the preflight removes the old shim, which
# Homebrew would otherwise refuse to link over.
cask "tempest" do
  version "0.55.1"
  sha256 "714da06faed5db1f0d2b31324e5ad654ffdf864a7c4ca710a8089febbfef03cc"

  url "https://github.com/MattFlower/tempest-rs/releases/download/v#{version}/Tempest.dmg"
  name "Tempest"
  desc "Workspace for developers working alongside AI coding agents"
  homepage "https://gotempest.net"

  depends_on macos: ">= :ventura"

  preflight do
    shim = "#{HOMEBREW_PREFIX}/bin/tempest"
    if File.file?(shim) && !File.symlink?(shim) &&
       File.read(shim).include?("Installed by the tempest Homebrew cask")
      FileUtils.rm_f(shim)
    end
  end

  app "Tempest.app"
  binary "#{appdir}/Tempest.app/Contents/MacOS/tempest"

  zap trash: [
    "~/Library/Application Support/com.tempest.app",
    "~/Library/Caches/com.tempest.app",
    "~/Library/Preferences/com.tempest.app.plist",
    "~/Library/Saved Application State/com.tempest.app.savedState",
  ]
end
