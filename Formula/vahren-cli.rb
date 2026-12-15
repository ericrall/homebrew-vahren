class VahrenCli < Formula
  desc "Standalone CLI for Vahren post-quantum encrypted local vaults"
  homepage "https://vahren.rall.digital/"
  url "https://github.com/ericrall/vahren/releases/download/v0.5.0/vahren-cli-v0.5.0-macos-arm64.tar.gz"
  version "0.5.0"
  sha256 "6da3e856d8a6fa5c9e4ee43a0d865338aca09128ea9ed046a846ab72dbb0274b"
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
