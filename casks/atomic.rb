cask "atomic" do
  version "1.0.0"
  sha256 "f903eeef97895a263677b3d030f06c1852db8436703aa04e18ea9f29aaafea7d"

  domain = "https://github.com"
  repo = "/SirYehuda/Atomic"

  url "#{domain}#{repo}/raw/main/Atomic.dmg"
  name "Atomic"
  desc "Tiny macro recorder and utility panel for macOS"
  homepage "#{domain}#{repo}"

  depends_on macos: ">= :catalina"

  app "Atomic.app"

  zap trash: [
    "~/Library/Application Support/Atomic",
    "~/Library/Logs/Atomic.log",
    "~/Library/Preferences/io.github.ja-godfrey.atomic.plist",
  ]
end
