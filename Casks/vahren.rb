cask "vahren" do
  arch arm: "arm64"

  version "0.15.0"
  sha256 "09b1cdfc92d7f70dc46e370cebcb217c10e7c2cef4adf966bb247766b8d7e0a4"

  url "https://github.com/ericrall/vahren/releases/download/v#{version}/Vahren-v#{version}-macos-#{arch}.dmg",
      verified: "github.com/ericrall/vahren/"
  name "Vahren"
  desc "Sovereign local-first Private AI Chat, Ephemeral RAM Chat, and encrypted vault for macOS"
  homepage "https://vahren.rall.digital/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "Vahren.app"

  zap trash: [
    "~/Library/Application Support/digital.rall.vahren",
    "~/Library/Caches/digital.rall.vahren",
    "~/Library/Preferences/digital.rall.vahren.plist",
    "~/Library/WebKit/digital.rall.vahren",
  ]
end
