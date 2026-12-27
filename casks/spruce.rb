cask "spruce" do
  version "2.0.0"

  on_intel do
    sha256 "71d65cd6769cfb51cc48d6478622116b1ef22c16ffa76a08bc50725444d5fa9d"
    url "https://github.com/SirYehuda/spruce/releases/download/v#{version}/Spruce-intel.dmg"
  end

  on_arm do
    sha256 "d5216be8c4c58635aff7a7b1a0acb3f812877f87e9a091f64217fc16e2e50635"
    url "https://github.com/SirYehuda/spruce/releases/download/v#{version}/Spruce-silicon.dmg"
  end

  name "Spruce"
  desc "Tiny macro recorder, AI assistant and 75-tool utility panel for macOS"
  homepage "https://github.com/SirYehuda/spruce"

  app "Spruce.app"

  zap trash: [
    "~/Library/Application Support/Spruce",
    "~/Library/Logs/Spruce.log",
    "~/Library/Preferences/io.github.siryehuda.spruce.plist",
  ]
end
