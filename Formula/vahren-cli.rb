class VahrenCli < Formula
  desc "Standalone CLI for Vahren post-quantum encrypted local vaults"
  homepage "https://vahren.rall.digital/"
  url "https://github.com/ericrall/vahren/releases/download/v0.3.0/vahren-cli-v0.3.0-macos-arm64.tar.gz"
  version "0.3.0"
  sha256 "f3b08bcc75ae4f6e01a910c05090cec6110a57d4dc2d37104e61ea78f18a494a"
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
