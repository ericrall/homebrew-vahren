class VahrenCli < Formula
  desc "Standalone CLI for Vahren post-quantum encrypted local vaults"
  homepage "https://vahren.rall.digital/"
  url "https://github.com/ericrall/vahren/releases/download/v0.14.2/vahren-cli-v0.14.2-macos-arm64.tar.gz"
  version "0.14.2"
  sha256 "a1ff26fa5e9553e6fe4743438bf7a9b15fc0e9e219cfa252ea7272bd3b9963a9"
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
