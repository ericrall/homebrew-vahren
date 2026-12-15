cask "vahren" do
  arch arm: "arm64"

  version "0.6.0"
  sha256 "f1d69698e460950bb9ab330a0b79f05d9fccb97c3f5e38d09e722d1d4fa3c5d3"

  url "https://github.com/ericrall/vahren/releases/download/v#{version}/Vahren-v#{version}-macos-#{arch}.dmg",
      verified: "github.com/ericrall/vahren/"
  name "Vahren"
  desc "Zero-cloud, post-quantum local-first encrypted digital home for macOS"
  homepage "https://vahren.rall.digital/"

  livecheck do
    url :url
    strategy :github_latest
  end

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
