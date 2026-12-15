class VahrenCli < Formula
  desc "Standalone CLI for Vahren post-quantum encrypted local vaults"
  homepage "https://vahren.rall.digital/"
  url "https://github.com/ericrall/vahren/releases/download/v0.7.0/vahren-cli-v0.7.0-macos-arm64.tar.gz"
  version "0.7.0"
  sha256 "f76b853023f3da967d116abe644adbd4a180192bb4ede4e532f5d7d63471e9c0"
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
