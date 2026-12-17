class VahrenCli < Formula
  desc "Standalone CLI for Vahren post-quantum encrypted local vaults"
  homepage "https://vahren.rall.digital/"
  url "https://github.com/ericrall/vahren/releases/download/v0.12.1/vahren-cli-v0.12.1-macos-arm64.tar.gz"
  version "0.12.1"
  sha256 "20f0ef2b39f2aabb9d713c2be52b0251da4ec7882e3e38ec377a18b0e78b7e9c"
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
