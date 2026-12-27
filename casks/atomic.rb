cask "atomic" do
  version "1.0.3"

  on_intel do
    sha256 "2328056385a1486afe1087a5018040984bf2546d556f916b5f93e3f1c8d01f63"
    url "https://github.com/SirYehuda/Atomic/releases/download/v#{version}/Atomic-intel.dmg"
  end

  on_arm do
    sha256 "9194dd0bb0620dec2df588d902f41ddc0771649b535f28dd85a632c283ad8e84"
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
