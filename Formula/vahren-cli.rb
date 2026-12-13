class VahrenCli < Formula
  desc "Standalone CLI for Vahren post-quantum encrypted local vaults"
  homepage "https://vahren.rall.digital/"
  url "https://github.com/ericrall/vahren/releases/download/v0.4.0/vahren-cli-v0.4.0-macos-arm64.tar.gz"
  version "0.4.0"
  sha256 "418d4206e42aab78d628663ef0a9e9323500ab201ff21e1daf976fa0f466331e"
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
