class VahrenCli < Formula
  desc "Standalone CLI for Vahren post-quantum encrypted local vaults"
  homepage "https://vahren.rall.digital/"
  url "https://github.com/ericrall/vahren/releases/download/v0.8.1/vahren-cli-v0.8.1-macos-arm64.tar.gz"
  version "0.8.1"
  sha256 "92049969f8cedcd8577353f0c3635e7ea939b4890d9658d2edb878e026f8d5d2"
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
