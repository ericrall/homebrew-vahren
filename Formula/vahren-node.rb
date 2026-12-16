class VahrenNode < Formula
  desc "Self-hosted Home Box blind E2EE sync relay and presence node for Vahren"
  homepage "https://vahren.rall.digital/"
  url "https://github.com/ericrall/vahren/releases/download/v0.11.0/vahren-node-v0.11.0-macos-arm64.tar.gz"
  version "0.11.0"
  sha256 "ac0a2c55145f8a5b94e07d2f3bb905980f7ccfdcdda70c0954b37f5e82f1fd5b"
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
