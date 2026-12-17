cask "vahren" do
  arch arm: "arm64"

  version "0.12.1"
  sha256 "97d226e0935dd3e951f18d1aff8754c6559248b8e5b636171faeb8b7a5a9ce1b"

  url "https://github.com/ericrall/vahren/releases/download/v#{version}/Vahren-v#{version}-macos-#{arch}.dmg",
      verified: "github.com/ericrall/vahren/"
  name "Vahren"
  desc "Zero-cloud, post-quantum local-first encrypted digital home for macOS"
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
