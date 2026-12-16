class VahrenCli < Formula
  desc "Standalone CLI for Vahren post-quantum encrypted local vaults"
  homepage "https://vahren.rall.digital/"
  url "https://github.com/ericrall/vahren/releases/download/v0.12.0/vahren-cli-v0.12.0-macos-arm64.tar.gz"
  version "0.12.0"
  sha256 "674361193a104ebcbd78cee869852f6f997b7d69cca02cfb199b1f333e650a5c"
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
