cask "isla" do
  version "2.1.0"
  sha256 "287d51e0a1b04308e110cc43225061382b4857ca954d8fbb8af9f2986a53ad0f"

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
