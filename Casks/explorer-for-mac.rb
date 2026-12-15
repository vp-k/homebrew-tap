cask "explorer-for-mac" do
  version "1.3.1"
  sha256 "075f44ff84f7e46b5fa6391782aff711374d461fb73ace16ed23fbb53019264b"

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
