cask "gitzy" do
  # Both values are printed by Gitzy's scripts/release.sh at the end of a full run.
  version "0.5.6"
  sha256 "10ff3d2568c5f4c3cad89b7d42c94551f6d9df09d500f2bc1f718d5050c9ce3b"

  url "https://github.com/Mikimoto/homebrew-gitzy/releases/download/v#{version}/Gitzy-#{version}.dmg"
  name "Gitzy"
  desc "Git client with a commit graph, staging by chunk or line, and a conflict editor"
  homepage "https://github.com/Mikimoto/homebrew-gitzy"

  depends_on macos: :sonoma

  app "Gitzy.app"
  # The `gitzy [path]` command ships inside the app, so it updates with it.
  binary "#{appdir}/Gitzy.app/Contents/Resources/gitzy"

  zap trash: [
    "~/Library/Preferences/com.mikimoto.gitzy.plist",
    "~/Library/Saved Application State/com.mikimoto.gitzy.savedState",
  ]
end
