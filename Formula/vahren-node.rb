class VahrenNode < Formula
  desc "Self-hosted Home Box blind E2EE sync relay, presence node, and LAN GPU offload for Vahren"
  homepage "https://vahren.rall.digital/"
  url "https://github.com/ericrall/vahren/releases/download/v0.12.1/vahren-node-v0.12.1-macos-arm64.tar.gz"
  version "0.12.1"
  sha256 "3f67298732852b6a01a4b17f47c9ccdfb0653a8a46f5f310881b583c006d82dc"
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
