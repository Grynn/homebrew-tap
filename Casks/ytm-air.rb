cask "ytm-air" do
  version "0.2.1"
  sha256 "358dff106e77a75b19ce73acbcc3391491ebdd95322aa13f8f87c48c6047d173"

  url "https://github.com/Grynn/ytm-air/releases/download/v#{version}/YTM-Air-#{version}.zip"
  name "YTM Air"
  desc "YouTube Music in its own window, with AirPlay just for that window"
  homepage "https://github.com/Grynn/ytm-air"

  depends_on macos: :sonoma

  app "YTMAir.app", target: "YTM Air.app"

  # Ad-hoc signed, not notarised: without this, Gatekeeper blocks the first open of the
  # quarantined download.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/YTM Air.app"]
  end

  # The YouTube sign-in lives in the WebKit data store; zap removes it.
  zap trash: [
    "~/Library/Caches/com.grynn.ytm-air",
    "~/Library/HTTPStorages/com.grynn.ytm-air",
    "~/Library/Preferences/com.grynn.ytm-air.plist",
    "~/Library/Saved Application State/com.grynn.ytm-air.savedState",
    "~/Library/WebKit/com.grynn.ytm-air",
  ]
end
