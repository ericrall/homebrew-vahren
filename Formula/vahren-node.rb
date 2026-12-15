class VahrenNode < Formula
  desc "Self-hosted Home Box blind E2EE sync relay and presence node for Vahren"
  homepage "https://vahren.rall.digital/"
  url "https://github.com/ericrall/vahren/releases/download/v0.5.0/vahren-node-v0.5.0-macos-arm64.tar.gz"
  version "0.5.0"
  sha256 "c3bf0dcbdd336a2b9a6842ffe0c658e1a9fcca6762b3c48a86105f452b4834ff"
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
