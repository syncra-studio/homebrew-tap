cask "brigadier" do
  arch arm: "arm64", intel: "x64"

  version "0.2.0"
  sha256 arm:   "8f6cd0dcd3ccc1a17fd6b73e8c20c852488f39bb601dc9655727c0c47d938561",
         intel: "dc62743330324c6b3eb31aee1c0d61e99ebd82cb32b7d38505d261961b069e7a"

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
  depends_on macos: :sonoma

  app "Brigadier.app"

  # The daemon's launchd job is ai.brigadier.daemon.<hash of the data folder>. Stopped after quit,
  # because an open app starts it again; sessions run in processes of their own and keep going.
  # Every ai.brigadier.daemon.* job stops, a developer's dev daemons too.
  uninstall quit:   "sh.brigadier.app",
            script: {
              executable: "/bin/sh",
              args:       ["-c", "launchctl list | awk '$3 ~ /^ai[.]brigadier[.]daemon[.]/ {print $3}' | " \
                                 "while read -r job; do launchctl bootout \"gui/$(id -u)/$job\"; done"],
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
