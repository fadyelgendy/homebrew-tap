cask "tickbox-desktop" do
  version "0.16.0"
  sha256 "5931492c5d751881d61564aa04a7a06c9ac69fef20592faa8556443081cd5de3"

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
