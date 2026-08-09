cask "soundkitten" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.1"
  sha256 arm:   "169e153cb494793f161d92527c01ced3eb0d090ea56bfc069ef54ae86a41fdbd",
         intel: "c0aa548188efff056f91bb75152edb8e2d18b2354e23de71387b4631ea5507b8"

  url "https://updates.soundkitten.org/#{version}/SoundKitten_#{version}_#{arch}.dmg"
  name "SoundKitten"
  desc "Unofficial, open-source, streaming-only client for SoundCloud"
  homepage "https://soundkitten.org/"

  # The app isn't notarized (no Apple Developer Program membership yet, see
  # soundkitten.org/download for the manual workaround). Homebrew installs
  # bypass Gatekeeper's quarantine flag as part of a normal `brew install
  # --cask`, so this is the clean install path until that changes.
  auto_updates true
  depends_on macos: ">= :monterey"

  app "SoundKitten.app"

  zap trash: [
    "~/Library/Application Support/com.soundkitten.app",
    "~/Library/Caches/com.soundkitten.app",
    "~/Library/Preferences/com.soundkitten.app.plist",
    "~/Library/Saved Application State/com.soundkitten.app.savedState",
    "~/Library/WebKit/com.soundkitten.app",
  ]
end
