class VahrenCli < Formula
  desc "Standalone CLI for Vahren post-quantum encrypted local vaults"
  homepage "https://vahren.rall.digital/"
  url "https://github.com/ericrall/vahren/releases/download/v0.6.0/vahren-cli-v0.6.0-macos-arm64.tar.gz"
  version "0.6.0"
  sha256 "0231fc9f14cbc96eecaaf97b62bf7189169a40025e98224df7a0454453568f13"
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
