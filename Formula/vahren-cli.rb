class VahrenCli < Formula
  desc "Standalone CLI for Vahren post-quantum encrypted local vaults"
  homepage "https://vahren.rall.digital/"
  url "https://github.com/ericrall/vahren/releases/download/v0.14.0/vahren-cli-v0.14.0-macos-arm64.tar.gz"
  version "0.14.0"
  sha256 "2f8aac3963f490d9e8dd024f5e4733ca4ac13a9f189659ac2b8e7895701ab901"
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
