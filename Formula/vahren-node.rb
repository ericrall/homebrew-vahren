class VahrenNode < Formula
  desc "Self-hosted Home Box blind E2EE sync relay, presence node, and LAN GPU offload for Vahren"
  homepage "https://vahren.rall.digital/"
  url "https://github.com/ericrall/vahren/releases/download/v0.12.0/vahren-node-v0.12.0-macos-arm64.tar.gz"
  version "0.12.0"
  sha256 "a8bb930502d44a3c85871f47eee4be47c6d7d317c4677540d6d8535bf7d2cf1d"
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
