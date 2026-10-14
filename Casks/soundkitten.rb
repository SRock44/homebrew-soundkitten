cask "soundkitten" do
  arch arm: "aarch64", intel: "x64"

  version "0.2.6"
  sha256 arm:   "bd34bfdfa14fc611b68355a441629e20e6730be74bfda3eb4e64eec56092a59c",
         intel: "53bfc2fa6252ef0babe2eb7f1d96ff909cf55ae3fd5c84a3a03b597e0cdddd3e"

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
