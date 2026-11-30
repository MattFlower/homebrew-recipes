cask "tempest" do
  version "0.26.0"
  sha256 "4206ba45689bcff99c6420c5a36f86e684569418f1a0afca2c84c59f57f86aac"

  url "https://github.com/MattFlower/tempest/releases/download/v#{version}/Tempest.dmg"
  name "Tempest"
  desc "macOS developer tool for AI-assisted coding"
  homepage "https://gotempest.net"

  depends_on macos: ">= :ventura"

  app "Tempest.app"

  # Tempest.app ships as Electrobun's self-extracting launcher; the
  # real bundle, including Contents/Resources/app/bun/tempest, only
  # appears after the app's first launch. A `binary` stanza would
  # fail at install time, so put a shim on PATH that runs the
  # bundled launcher once it exists.
  postflight do
    shim = "#{HOMEBREW_PREFIX}/bin/tempest"
    launcher = "#{appdir}/Tempest.app/Contents/Resources/app/bun/tempest"
    ours = !File.exist?(shim) || File.symlink?(shim) ||
           File.read(shim).include?("Installed by the tempest Homebrew cask")
    if ours
      FileUtils.rm_f(shim)
      File.write(shim, <<~SH)
        #!/bin/sh
        # Installed by the tempest Homebrew cask.
        launcher="#{launcher}"
        if [ ! -x "$launcher" ]; then
          echo "tempest: open Tempest.app once to finish installing the tempest CLI" >&2
          exit 1
        fi
        exec "$launcher" "$@"
      SH
      FileUtils.chmod(0755, shim)
    else
      opoo "#{shim} already exists and was not installed by this cask; leaving it alone"
    end
  end

  uninstall_postflight do
    shim = "#{HOMEBREW_PREFIX}/bin/tempest"
    if File.file?(shim) && File.read(shim).include?("Installed by the tempest Homebrew cask")
      FileUtils.rm_f(shim)
    end
  end

  zap trash: [
    "~/Library/Application Support/com.tempest.app",
    "~/Library/Preferences/com.tempest.app.plist",
    "~/Library/Caches/com.tempest.app",
  ]
end
