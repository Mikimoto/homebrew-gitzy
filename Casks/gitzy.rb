cask "gitzy" do
  # Both values are printed by Gitzy's scripts/release.sh at the end of a full run.
  version "0.4.8"
  sha256 "36d9a22bfb11b4e12d36ce9cf135bfbeb9cfb69e0c9ba49a76ea97c63cc88ead"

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
