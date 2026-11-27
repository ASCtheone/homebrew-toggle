cask "toggle" do
  version "0.1.0"
  sha256 "1d2be8bf2ca244fd531a926cbb4894dfda95f040a79be562dd4b8e2f5255d8f1"

  url "https://github.com/ASCtheone/toggle/releases/download/v#{version}/TOGGLE-#{version}.zip"
  name "TØGGLE"
  desc "Menu-bar companion for the TØGGLE Bluetooth keyboard/mouse switch"
  homepage "https://github.com/ASCtheone/toggle"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "TØGGLE.app"

  # Not notarized (ad-hoc signed): clear the download quarantine so it opens.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/TØGGLE.app"]
  end

  uninstall quit: "io.toggle.menu"

  zap trash: "~/Library/Preferences/io.toggle.menu.plist"
end
