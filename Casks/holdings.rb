cask "holdings" do
  version "0.5.2"
  sha256 "53f691f7d21daa5e15215196293866718c377d3083b1d498b66b43c23a85a1ae"

  # The repository is private, so the build is not published anywhere public. Set
  # HOMEBREW_HOLDINGS_URL (e.g. in ~/.homebrew/brew.env) to the folder that holds the
  # zips. The fallback only keeps `brew tap` and `brew update` loading this cask.
  url "#{ENV.fetch("HOMEBREW_HOLDINGS_URL", "https://holdings.invalid")}/Holdings-mac-#{version}.zip"
  name "Holdings"
  desc "IBKR holdings dashboard with desktop widgets"
  homepage "https://github.com/Grynn/holdings-widget"

  depends_on macos: :sonoma

  app "Holdings.app"

  # Signed with a personal Apple Development certificate, not notarised: without this,
  # Gatekeeper blocks the first open of a quarantined download.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Holdings.app"]
  end

  zap trash: [
    "~/Library/Containers/com.grynn.holdings.mac",
    "~/Library/Containers/com.grynn.holdings.mac.widgets",
    "~/Library/Group Containers/G3CWP62SH7.com.grynn.holdings",
  ]

  caveats <<~EOS
    The download comes from HOMEBREW_HOLDINGS_URL (see ~/.homebrew/brew.env).

    Open Holdings, then Settings: paste the Base URL, Token and Cloudflare
    Access fields from your Mac-setup notes, Save, Test connection.

    Add the widget: right-click the desktop, Edit Widgets, search Holdings.
  EOS
end
