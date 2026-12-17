class VahrenCli < Formula
  desc "Standalone CLI for Vahren post-quantum encrypted local vaults"
  homepage "https://vahren.rall.digital/"
  url "https://github.com/ericrall/vahren/releases/download/v0.13.0/vahren-cli-v0.13.0-macos-arm64.tar.gz"
  version "0.13.0"
  sha256 "d5eae9346075ba01d48bf83c627d3acbe835f3723e1722eb2c9db8c8117456c1"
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
