cask "vahren" do
  arch arm: "arm64"

  version "0.14.3"
  sha256 "749023978d70981b0a3b38eaa6b90c138f9c8729539174807e0e264da37b8e71"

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
