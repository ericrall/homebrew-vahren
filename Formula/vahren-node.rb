class VahrenNode < Formula
  desc "Self-hosted Home Box blind E2EE sync relay, presence node, and LAN GPU offload for Vahren"
  homepage "https://vahren.rall.digital/"
  url "https://github.com/ericrall/vahren/releases/download/v0.14.2/vahren-node-v0.14.2-macos-arm64.tar.gz"
  version "0.14.2"
  sha256 "042a732a9be7cfb830cdc5a255b23e612b757b562264772be3c6549f1f1e16f6"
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
