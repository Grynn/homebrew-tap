cask "ytm-air" do
  version "0.3.0"
  sha256 "88236793bd336a0d8765e1f8f3be18b2d51078a87a03f511bf3f108b8ffeb96b"

  url "https://github.com/Grynn/ytm-air/releases/download/v#{version}/YTM-Air-#{version}.zip"
  name "YTM Air"
  desc "YouTube Music in its own window, with AirPlay just for that window"
  homepage "https://github.com/Grynn/ytm-air"

  auto_updates true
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
