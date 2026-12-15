class VahrenNode < Formula
  desc "Self-hosted Home Box blind E2EE sync relay and presence node for Vahren"
  homepage "https://vahren.rall.digital/"
  url "https://github.com/ericrall/vahren/releases/download/v0.8.1/vahren-node-v0.8.1-macos-arm64.tar.gz"
  version "0.8.1"
  sha256 "20a9de2788fbf35627171c5e01b1cca5fc1451c2704eac4223cd269960d58962"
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
