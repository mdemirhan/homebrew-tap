cask "browsey" do
  version "4.0.0"
  sha256 "bd594445fcb2e1dcf744c6cd2733bcba0d5aba3285e7c477257dd576a6639ddd"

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
