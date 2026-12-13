class VahrenNode < Formula
  desc "Self-hosted Home Box blind E2EE sync relay and presence node for Vahren"
  homepage "https://vahren.rall.digital/"
  url "https://github.com/ericrall/vahren/releases/download/v0.3.0/vahren-node-v0.3.0-macos-arm64.tar.gz"
  version "0.3.0"
  sha256 "0dc75c5e071e287283fb8b31b0f83fa166d244fbd6a09f6ca70871c736cafdbf"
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
