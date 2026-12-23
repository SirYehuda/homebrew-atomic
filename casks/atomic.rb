cask "atomic" do
  version "1.0.0"
  sha256 "a8dba89dee3fe2cd46321cd2ad2b9217fbf97b6e97d2a8423c0a12edc1676b46"

  domain = "https://github.com"
  repo = "/SirYehuda/Atomic"

  url "#{domain}#{repo}/raw/main/Atomic.dmg"
  name "Atomic"
  desc "Tiny macro recorder and utility panel for macOS"
  homepage "#{domain}#{repo}"

  depends_on macos: ">= :sonoma"

  app "Atomic.app"

  zap trash: [
    "~/Library/Application Support/Atomic",
    "~/Library/Logs/Atomic.log",
    "~/Library/Preferences/io.github.ja-godfrey.atomic.plist",
  ]
end
