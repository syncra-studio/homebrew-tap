cask "brigadier" do
  arch arm: "arm64", intel: "x64"

  version "1.1.0"
  sha256 arm:   "a44693f0818a15a74fec70c787e7441262ba1f684f036d06edf1a60831c04c0b",
         intel: "37b20c2fd96b3054b2828484c82b9e49b76373dccb9d33c5c42c28eaef660c2c"

  url "https://github.com/syncra-studio/brigadier/releases/download/v#{version}/Brigadier-#{version}-#{arch}.dmg"
  name "Brigadier"
  desc "Runs your coding CLIs as one team"
  homepage "https://github.com/syncra-studio/brigadier"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:-[\w.]+)?)$/i)
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Brigadier.app"

  # The daemon's launchd job is ai.brigadier.daemon.<hash of the data folder>. Stopped after quit,
  # because an open app starts it again; sessions run in processes of their own and keep going.
  # Every ai.brigadier.daemon.* job stops, a developer's dev daemons too.
  uninstall quit:   "sh.brigadier.app",
            script: {
              executable: "/bin/sh",
              args:       [
                "-c",
                "launchctl list | awk '$3 ~ /^ai[.]brigadier[.]daemon[.]/ {print $3}' | " \
                "while read -r job; do launchctl bootout \"gui/$(id -u)/$job\"; done && " \
                "exec \"$1\" uninstall-cleanup",
                "--",
                "#{appdir}/Brigadier.app/Contents/Resources/bin/brigadier",
              ],
            }

  # Never ~/Library/Application Support/Brigadier: it holds the sessions and work [D164].
  # The ai.brigadier.app paths are the 0.1.0 alpha's.
  zap trash: [
    "~/Library/Application Support/ai.brigadier.app",
    "~/Library/Caches/ai.brigadier.app",
    "~/Library/Caches/brigadier-updater",
    "~/Library/Caches/sh.brigadier.app",
    "~/Library/Caches/sh.brigadier.app.ShipIt",
    "~/Library/HTTPStorages/ai.brigadier.app",
    "~/Library/HTTPStorages/ai.brigadier.app.binarycookies",
    "~/Library/HTTPStorages/sh.brigadier.app",
    "~/Library/HTTPStorages/sh.brigadier.app.binarycookies",
    "~/Library/Logs/ai.brigadier.app",
    "~/Library/Logs/Brigadier",
    "~/Library/Preferences/ai.brigadier.app.plist",
    "~/Library/Preferences/sh.brigadier.app.plist",
    "~/Library/Saved Application State/ai.brigadier.app.savedState",
    "~/Library/Saved Application State/sh.brigadier.app.savedState",
    "~/Library/WebKit/ai.brigadier.app",
  ]
end
