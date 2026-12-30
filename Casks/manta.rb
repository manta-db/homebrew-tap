cask "manta" do
  arch arm: "arm64", intel: "x86_64"

  version "0.3.0"
  sha256 arm:   "5ec368ec4343743af693aa1090fdfaf70da29f46463d2ed8f442af51c5db38dc",
         intel: "fe72ca971373cc4074b322871c8f6afd6e66825ba05fb958b49aa7be0b08b037"

  url "https://github.com/manta-db/manta/releases/download/v#{version}/Manta-#{version}-macos-#{arch}.dmg"
  name "Manta"
  desc "Database client where coding agents ask before they write"
  homepage "https://mantadb.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Manta.app"
  binary "#{appdir}/Manta.app/Contents/MacOS/manta"

  zap trash: [
    "~/Library/Application Support/manta",
    "~/Library/Preferences/dev.manta-db.manta.plist",
    "~/Library/Saved Application State/dev.manta-db.manta.savedState",
  ]

  caveats <<~EOS
    Manta is not notarized by Apple yet, so macOS blocks it the first time you open it.
    To allow it, go to System Settings > Privacy & Security and choose Open Anyway.
  EOS
end
