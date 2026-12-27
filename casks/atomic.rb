cask "atomic" do
  version "1.2.0"

  on_intel do
    sha256 "f3855443d8f821173d4adadb3230a20aef3c61ca2b6397d1e94166a8e05d47e6"
    url "https://github.com/SirYehuda/Atomic/releases/download/v#{version}/Atomic-intel.dmg"
  end

  on_arm do
    sha256 "98bdb3e56d39a789c18d2d063bd8ad0ed2bd1d225437b21ac83a3f2c50191697"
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
