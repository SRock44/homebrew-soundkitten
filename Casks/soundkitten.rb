cask "soundkitten" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.3"
  sha256 arm:   "87f4bd1d0e32dfff040a933d2063535a70e3c0caf6cdfc8e0cba98f18a8a461c",
         intel: "dcda5f1d53754278b531f34d1feb08cc3df2cae6a3309b4bc35c6defe765c178"

  url "https://updates.soundkitten.org/#{version}/SoundKitten_#{version}_#{arch}.dmg"
  name "SoundKitten"
  desc "Unofficial, open-source, streaming-only client for SoundCloud"
  homepage "https://soundkitten.org/"

  # The app isn't notarized (no Apple Developer Program membership yet, see
  # soundkitten.org/download for the manual workaround). Homebrew does NOT
  # strip the quarantine flag by default for a plain `app` stanza (confirmed
  # live: a brew-installed copy still got Gatekeeper's "damaged" rejection),
  # so this has to be done explicitly, otherwise this cask is no better than
  # just downloading the dmg directly.
  auto_updates true
  depends_on macos: :monterey

  app "SoundKitten.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/SoundKitten.app"]
  end

  zap trash: [
    "~/Library/Application Support/com.soundkitten.app",
    "~/Library/Caches/com.soundkitten.app",
    "~/Library/Preferences/com.soundkitten.app.plist",
    "~/Library/Saved Application State/com.soundkitten.app.savedState",
    "~/Library/WebKit/com.soundkitten.app",
  ]
end
