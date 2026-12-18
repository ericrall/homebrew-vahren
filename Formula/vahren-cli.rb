class VahrenCli < Formula
  desc "Standalone CLI for Vahren post-quantum encrypted local vaults"
  homepage "https://vahren.rall.digital/"
  url "https://github.com/ericrall/vahren/releases/download/v0.15.0/vahren-cli-v0.15.0-macos-arm64.tar.gz"
  version "0.15.0"
  sha256 "e12cf8c22a60d1eebb464b1547e8e519dda32f43634ecd4b90c8d17ffa56bc38"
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
