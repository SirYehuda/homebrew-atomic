cask "atomic" do
  version "1.1.0"

  on_intel do
    sha256 "28a2b621b3e9ce27f14b11cc52bc0170dca79f39cc5a2a153c6b394aa59400fe"
    url "https://github.com/SirYehuda/Atomic/releases/download/v#{version}/Atomic-intel.dmg"
  end

  on_arm do
    sha256 "fa3573e9d47e452c20064b8df19829e8e789dc938ab9ac8ee3b6eda747c7edeb"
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
