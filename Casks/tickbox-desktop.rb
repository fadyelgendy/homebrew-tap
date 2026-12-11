cask "tickbox-desktop" do
  version "0.15.0"
  sha256 "c7034ea3a3f51e0293a412cfa6980fddafc9523c46ad410adb80266340491d05"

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
