class VahrenCli < Formula
  desc "Standalone CLI for Vahren post-quantum encrypted local vaults"
  homepage "https://vahren.rall.digital/"
  url "https://github.com/ericrall/vahren/releases/download/v0.10.0/vahren-cli-v0.10.0-macos-arm64.tar.gz"
  version "0.10.0"
  sha256 "59d1d68e8396e2a1860a74f24a3494e62ba45479a9fe39c4eb55d3c156e9480e"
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
