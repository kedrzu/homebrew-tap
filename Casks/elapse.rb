# Rendered by scripts/cask.sh into kedrzu/homebrew-tap's Casks/elapse.rb; edit the template, not
# the tap.
cask "elapse" do
  version "0.2.0"
  sha256 "74a440c6a3daa0792e55d57ea3f85e875f2ac91dc4edc096a92524fa11d7980c"

  url "https://github.com/kedrzu/elapse/releases/download/v#{version}/Elapse-#{version}.zip"
  name "Elapse"
  desc "Passive monitor of continuous sitting without a proper break"
  homepage "https://github.com/kedrzu/elapse"

  livecheck do
    url :url
    strategy :github_latest
  end

  # Sparkle updates the app in place, during a break.
  auto_updates true
  depends_on macos: :tahoe

  app "Elapse.app"

  uninstall quit: "dev.kedrzu.Elapse"

  # The data directories and preferences domains of a normal and of an ELAPSE_FAST run
  # (Sources/Elapse/Persistence/StorageLocation.swift).
  zap trash: [
    "~/Library/Application Support/Elapse (fast)",
    "~/Library/Application Support/Elapse",
    "~/Library/Preferences/dev.kedrzu.Elapse.fast.plist",
    "~/Library/Preferences/dev.kedrzu.Elapse.plist",
  ]
end
