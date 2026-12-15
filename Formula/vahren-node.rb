class VahrenNode < Formula
  desc "Self-hosted Home Box blind E2EE sync relay and presence node for Vahren"
  homepage "https://vahren.rall.digital/"
  url "https://github.com/ericrall/vahren/releases/download/v0.6.0/vahren-node-v0.6.0-macos-arm64.tar.gz"
  version "0.6.0"
  sha256 "6e62f0c10b86d5dbde170730a14c4614b80e12a3f7ec2cbcb31b4ce4d16812b8"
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
