cask "vahren" do
  arch arm: "arm64"

  version "0.8.1"
  sha256 "4766ef859707ded399d709e9d2d2abf2216b429ed95e9ebd9d3cd4db5cbe028e"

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
