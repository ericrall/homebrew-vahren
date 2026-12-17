class VahrenNode < Formula
  desc "Self-hosted Home Box blind E2EE sync relay, presence node, and LAN GPU offload for Vahren"
  homepage "https://vahren.rall.digital/"
  url "https://github.com/ericrall/vahren/releases/download/v0.14.0/vahren-node-v0.14.0-macos-arm64.tar.gz"
  version "0.14.0"
  sha256 "835ddecfd0cc319d128ae9854323471b8de32f00987e1ca0fb2001e300a4be01"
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
