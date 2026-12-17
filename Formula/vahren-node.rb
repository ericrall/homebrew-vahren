class VahrenNode < Formula
  desc "Self-hosted Home Box blind E2EE sync relay, presence node, and LAN GPU offload for Vahren"
  homepage "https://vahren.rall.digital/"
  url "https://github.com/ericrall/vahren/releases/download/v0.13.0/vahren-node-v0.13.0-macos-arm64.tar.gz"
  version "0.13.0"
  sha256 "dd543533c84dd5aa738bba422fe20d9fffc2df643c9311ffa343cdcb572664db"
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
