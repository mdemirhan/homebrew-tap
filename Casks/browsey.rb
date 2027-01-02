cask "browsey" do
  version "4.1.0"
  sha256 "69a4a49d414e2d62e087598b8355ab64114ea3a63a7e734877c332bd5cb54556"

  url "https://github.com/mdemirhan/browsey/releases/download/v#{version}/Browsey-arm64.dmg"
  name "Browsey"
  desc "File and photo browser"
  homepage "https://browsey.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Browsey.app"

  zap trash: [
    "~/Library/Application Support/app.browsey.mac",
    "~/Library/Caches/app.browsey.mac",
    "~/Library/Preferences/app.browsey.mac.plist",
    "~/Library/Saved Application State/app.browsey.mac.savedState",
  ]
end
