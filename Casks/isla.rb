cask "isla" do
  version "3.0.0"
  sha256 "e0f83e1cbf964ed3ccaccad3119bfc2e6bfe650479e3c36e22e63c3c3faa81a0"

  url "https://github.com/Feli2arias/isla/releases/download/v#{version}/Isla-v#{version}.zip"
  name "Isla"
  desc "AI coding agents living in your MacBook's notch"
  homepage "https://github.com/Feli2arias/isla"

  depends_on macos: ">= :tahoe"

  app "Isla.app"

  # Isla is free and not notarized; clear the quarantine flag so it opens without a warning.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Isla.app"]
  end

  uninstall quit: "com.feli24a.isla"

  zap trash: [
    "~/Library/Application Support/Isla",
    "~/Library/Preferences/com.feli24a.isla.plist",
  ]
end
