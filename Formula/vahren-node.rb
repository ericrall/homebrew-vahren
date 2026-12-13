class VahrenNode < Formula
  desc "Self-hosted Home Box blind E2EE sync relay and presence node for Vahren"
  homepage "https://vahren.rall.digital/"
  url "https://github.com/ericrall/vahren/releases/download/v0.4.0/vahren-node-v0.4.0-macos-arm64.tar.gz"
  version "0.4.0"
  sha256 "17d94a7bb7987cc67d1ef497f968e74021f34795e4a79177e3d6228f178bbbcc"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "vahren-node"
  end

  test do
    assert_match "vahren-node", shell_output("#{bin}/vahren-node --help")
  end
end
