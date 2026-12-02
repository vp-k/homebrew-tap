cask "explorer-for-mac" do
  version "1.3.0"
  sha256 "b243ae26c3bda1146b23aa3a9b2edd96c666b173de69a8f54323f9b4397cf862"

  url "https://github.com/vp-k/explorer-for-mac/releases/download/v#{version}/Explorer-#{version}.zip"
  name "Explorer for Mac"
  desc "File manager that works like Windows 11 File Explorer"
  homepage "https://github.com/vp-k/explorer-for-mac"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Explorer.app"

  zap trash: [
    "~/Library/Application Support/Explorer",
    "~/Library/Preferences/com.vp.explorer.plist",
    "~/Library/Saved Application State/com.vp.explorer.savedState",
  ]
end
