cask "explorer-for-mac" do
  version "1.2.1"
  sha256 "ff74889d5dbaec6ea6ad857e3d62d1fd0803d4f6c69c183020d1d9fa73eea21e"

  url "https://github.com/vp-k/explorer-for-mac/releases/download/v#{version}/Explorer-#{version}.zip"
  name "Explorer for Mac"
  desc "File manager that works like Windows 11 File Explorer"
  homepage "https://github.com/vp-k/explorer-for-mac"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Explorer.app"

  zap trash: [
    "~/Library/Application Support/Explorer",
    "~/Library/Preferences/com.vp.explorer.plist",
    "~/Library/Saved Application State/com.vp.explorer.savedState",
  ]
end
