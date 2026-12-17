class VahrenCli < Formula
  desc "Standalone CLI for Vahren post-quantum encrypted local vaults"
  homepage "https://vahren.rall.digital/"
  url "https://github.com/ericrall/vahren/releases/download/v0.14.1/vahren-cli-v0.14.1-macos-arm64.tar.gz"
  version "0.14.1"
  sha256 "2abd49058f55c2e9cd86dd3995a2f8c8e20f87f7aef4c12f42271dd6acc2844f"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "vahren-cli"
  end

  test do
    assert_match "vahren-cli", shell_output("#{bin}/vahren-cli --help")
  end
end
