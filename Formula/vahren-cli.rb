class VahrenCli < Formula
  desc "Standalone CLI for Vahren post-quantum encrypted local vaults"
  homepage "https://vahren.rall.digital/"
  url "https://github.com/ericrall/vahren/releases/download/v0.8.2/vahren-cli-v0.8.2-macos-arm64.tar.gz"
  version "0.8.2"
  sha256 "dcde2a6476b8ede572525615c419de909199f145c00edb4101bc58fa5dd52945"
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
