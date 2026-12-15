class VahrenNode < Formula
  desc "Self-hosted Home Box blind E2EE sync relay and presence node for Vahren"
  homepage "https://vahren.rall.digital/"
  url "https://github.com/ericrall/vahren/releases/download/v0.7.0/vahren-node-v0.7.0-macos-arm64.tar.gz"
  version "0.7.0"
  sha256 "d070dabdf659b38abec54fc05fe83f384d401954ba10e25e8485a2b7ee6b54e4"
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
