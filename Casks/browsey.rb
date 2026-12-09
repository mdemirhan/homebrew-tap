cask "browsey" do
  version "3.1.1"
  sha256 "15ea3876bfa923308d3f8371fb5673466f871d41aeeac86bd29712fa12c78977"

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
