class VahrenCli < Formula
  desc "Standalone CLI for Vahren post-quantum encrypted local vaults"
  homepage "https://vahren.rall.digital/"
  url "https://github.com/ericrall/vahren/releases/download/v0.11.0/vahren-cli-v0.11.0-macos-arm64.tar.gz"
  version "0.11.0"
  sha256 "bf14a7c1e88bdcc4cdcc8352d05fd21f0f2c61aea95334d46c84f7d409bb7dbe"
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
