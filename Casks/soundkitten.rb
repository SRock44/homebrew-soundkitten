cask "soundkitten" do
  arch arm: "aarch64", intel: "x64"

  version "0.2.4"
  sha256 arm:   "4619469452e195f68bde5db57a842c37314f1bd01fb7087e6330c4a46a9b3413",
         intel: "5b697bc6564956d38d28de6f9abb86fb854d6729b7f949c763e97fa3b3e24a3a"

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
