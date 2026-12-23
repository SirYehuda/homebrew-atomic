cask "atomic" do
  version "1.0.2"

  on_intel do
    sha256 "dd7a6be1a41bcf9baf0b27215cc491a7ef36a1ffe8f0bd46e345b76deea1cda4"
    url "https://github.com/SirYehuda/Atomic/releases/download/v#{version}/Atomic-intel.dmg"
  end

  on_arm do
    sha256 "1fb9f8efe5eca8a4349f8627ff6c8b506b2e844706d7a435c382fb9a2b809c80"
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
