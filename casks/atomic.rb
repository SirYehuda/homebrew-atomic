cask "atomic" do
  version "1.3.0"

  on_intel do
    sha256 "ac2a89adf64deb8ddb2f88e37b43ec89f9a9e838402f5d8ee7a3bb158f063659"
    url "https://github.com/SirYehuda/Atomic/releases/download/v#{version}/Atomic-intel.dmg"
  end

  on_arm do
    sha256 "4066eff1a56436f9f5c9ac626661bc64d6c0555376fc0a85ca8608844135eb46"
    url "https://github.com/SirYehuda/Atomic/releases/download/v#{version}/Atomic-silicon.dmg"
  end

  name "Atomic"
  desc "Tiny macro recorder and utility panel for macOS"
  homepage "https://github.com/SirYehuda/Atomic"

  app "Atomic.app"

  zap trash: [
    "~/Library/Application Support/Atomic",
    "~/Library/Logs/Atomic.log",
    "~/Library/Preferences/io.github.ja-godfrey.atomic.plist",
  ]
end
