cask "tickbox-desktop" do
  version "0.24.0"
  sha256 "e8bb2617e3fb9f46ef279118b1583655b30e0e4df2c0361190bef189777a1ae2"

  url "https://github.com/fadyelgendy/tickbox/releases/download/v#{version}/tickbox-gui_macOS.zip"
  name "TickBox"
  desc "Desktop app for the TickBox task manager"
  homepage "https://github.com/fadyelgendy/tickbox"

  depends_on macos: ">= :monterey"

  app "tickbox.app"
  binary "#{appdir}/tickbox.app/Contents/MacOS/tickbox-gui"

  # The app isn't notarized; drop the quarantine flag so macOS opens it.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/tickbox.app"]
  end
end
