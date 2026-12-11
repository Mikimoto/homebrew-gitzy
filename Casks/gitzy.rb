cask "gitzy" do
  # Both values are printed by Gitzy's scripts/release.sh at the end of a full run.
  version "0.5.5"
  sha256 "f5792a819bb42c403b9c29384e2e03fa58f729b81a03e70de6fef7fd0f5197fb"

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
