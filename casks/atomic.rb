cask "atomic" do
  version "1.0.1"
  sha256 "8d23fb59d2060233919f885918ea5903d9195647a2413596788e74ff5ea68d37"

  domain = "https://github.com"
  repo = "/SirYehuda/Atomic"

  url "#{domain}#{repo}/raw/main/Atomic.dmg"
  name "Atomic"
  desc "Tiny macro recorder and utility panel for macOS"
  homepage "#{domain}#{repo}"


  app "Atomic.app"

  zap trash: [
    "~/Library/Application Support/Atomic",
    "~/Library/Logs/Atomic.log",
    "~/Library/Preferences/io.github.ja-godfrey.atomic.plist",
  ]
end
