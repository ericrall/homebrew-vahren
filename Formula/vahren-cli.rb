class VahrenCli < Formula
  desc "Standalone CLI for Vahren post-quantum encrypted local vaults"
  homepage "https://vahren.rall.digital/"
  url "https://github.com/ericrall/vahren/releases/download/v0.14.3/vahren-cli-v0.14.3-macos-arm64.tar.gz"
  version "0.14.3"
  sha256 "766a93c48c3529f4d01d924d1a1bdb44b3e1f66ca369c141f3edf331046a02e1"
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
