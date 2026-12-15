class VahrenNode < Formula
  desc "Self-hosted Home Box blind E2EE sync relay and presence node for Vahren"
  homepage "https://vahren.rall.digital/"
  url "https://github.com/ericrall/vahren/releases/download/v0.8.0/vahren-node-v0.8.0-macos-arm64.tar.gz"
  version "0.8.0"
  sha256 "ca7d5946b9e7218510de63c419d4e719f85cc54623d97a7b6de5f540e84056a6"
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
