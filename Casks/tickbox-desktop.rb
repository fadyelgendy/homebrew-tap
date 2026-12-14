cask "tickbox-desktop" do
  version "0.28.0"
  sha256 "f2fbb57945b751227a5b37053a8db3bfbbe1842b58b5a695fcccb0770fcea8b2"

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
