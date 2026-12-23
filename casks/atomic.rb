cask "atomic" do
  version "1.0.1"

  on_intel do
    sha256 "52fdd386c8f3532d9f2f6bc38ded1b380bcfcb3eafadd1f0190fb652a630ce52"
    url "https://github.com/SirYehuda/Atomic/releases/download/v#{version}/Atomic-intel.dmg"
  end

  on_arm do
    sha256 "38fbae96de84665b65223228e7e8a9b118c82b1a81e274c2d5fab925b35f1345"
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
