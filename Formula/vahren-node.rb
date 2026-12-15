class VahrenNode < Formula
  desc "Self-hosted Home Box blind E2EE sync relay and presence node for Vahren"
  homepage "https://vahren.rall.digital/"
  url "https://github.com/ericrall/vahren/releases/download/v0.9.0/vahren-node-v0.9.0-macos-arm64.tar.gz"
  version "0.9.0"
  sha256 "feaf6d60632fa1e228ada56487f112fe655aa6651603d1cfe3b0b91e8cb3b0c3"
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
