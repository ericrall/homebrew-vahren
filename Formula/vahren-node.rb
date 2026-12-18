class VahrenNode < Formula
  desc "Self-hosted Home Box blind E2EE sync relay, presence node, and LAN GPU offload for Vahren"
  homepage "https://vahren.rall.digital/"
  url "https://github.com/ericrall/vahren/releases/download/v0.14.3/vahren-node-v0.14.3-macos-arm64.tar.gz"
  version "0.14.3"
  sha256 "e2bc44af572125f67ce26904b00c1f9b8e8f79ac838c8169545330cafb4985f1"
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
