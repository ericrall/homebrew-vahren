class VahrenCli < Formula
  desc "Standalone CLI for Vahren post-quantum encrypted local vaults"
  homepage "https://vahren.rall.digital/"
  url "https://github.com/ericrall/vahren/releases/download/v0.9.0/vahren-cli-v0.9.0-macos-arm64.tar.gz"
  version "0.9.0"
  sha256 "0ccd697c5e27e595562c0106b0e4460f1981f8add950bb70d1281b959f280ac5"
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
