cask "tickbox-desktop" do
  version "0.7.0"
  sha256 "bc107674855e0187caf9f554a85240947c63a24d3fed056f07370348d3497aae"

  url "https://github.com/fadyelgendy/tickbox/releases/download/v#{version}/tickbox-gui_macOS.zip"
  name "tickbox"
  desc "Desktop app for the tickbox task manager"
  homepage "https://github.com/fadyelgendy/tickbox"

  depends_on macos: ">= :monterey"

  app "tickbox.app"
  binary "#{appdir}/tickbox.app/Contents/MacOS/tickbox-gui"

  # The app isn't notarized; drop the quarantine flag so macOS opens it.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/tickbox.app"]
  end
end
