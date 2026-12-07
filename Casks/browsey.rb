cask "browsey" do
  version "3.0.0"
  sha256 "ff843e580ffac061be67bc06df6835d28c3acba83b1291d46bb5b84a2c940aab"

  url "https://github.com/mdemirhan/browsey/releases/download/v#{version}/Browsey-arm64.dmg"
  name "Browsey"
  desc "File and photo browser"
  homepage "https://browsey.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :tahoe"

  app "Browsey.app"

  zap trash: [
    "~/Library/Application Support/app.browsey.mac",
    "~/Library/Caches/app.browsey.mac",
    "~/Library/Preferences/app.browsey.mac.plist",
    "~/Library/Saved Application State/app.browsey.mac.savedState",
  ]
end
