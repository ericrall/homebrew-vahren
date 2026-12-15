class VahrenNode < Formula
  desc "Self-hosted Home Box blind E2EE sync relay and presence node for Vahren"
  homepage "https://vahren.rall.digital/"
  url "https://github.com/ericrall/vahren/releases/download/v0.8.2/vahren-node-v0.8.2-macos-arm64.tar.gz"
  version "0.8.2"
  sha256 "2b6ff0a7bceee6cbf5c2c3c1f7fada3a758731559fdaafc44c49111addd3313f"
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
