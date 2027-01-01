cask "browsey" do
  version "4.0.5"
  sha256 "0a0a1d7601c259b586581b337931d2a2e58d12e2166c4859fecbc0d96f1042c0"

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
