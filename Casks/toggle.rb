cask "toggle" do
  version "0.2.0"
  sha256 "4a2f89717de8dda6dc209c78665b659ad2eaa16e31d98b1fcca286419871cfd2"

  url "https://github.com/ASCtheone/toggle-releases/releases/download/v#{version}/TOGGLE-#{version}.zip"
  name "TØGGLE"
  desc "Menu-bar companion for the TØGGLE Bluetooth keyboard/mouse switch"
  homepage "https://github.com/ASCtheone/toggle-releases"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "TØGGLE.app"

  # Not notarized (ad-hoc signed): clear the download quarantine so it opens.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/TØGGLE.app"],
        writable_paths: ["TØGGLE.app"],
        writable_base:  :appdir,
        must_succeed:   false
  end

  uninstall quit: "io.toggle.menu"

  zap trash: "~/Library/Preferences/io.toggle.menu.plist"
end
