class VahrenNode < Formula
  desc "Self-hosted Home Box blind E2EE sync relay and presence node for Vahren"
  homepage "https://vahren.rall.digital/"
  url "https://github.com/ericrall/vahren/releases/download/v0.10.0/vahren-node-v0.10.0-macos-arm64.tar.gz"
  version "0.10.0"
  sha256 "39d659e76fe2b574f14eddd05a6d0bdd897ce3a9bb0c85e7900e9279fecdafb1"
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
