class VahrenCli < Formula
  desc "Standalone CLI for Vahren post-quantum encrypted local vaults"
  homepage "https://vahren.rall.digital/"
  url "https://github.com/ericrall/vahren/releases/download/v0.8.0/vahren-cli-v0.8.0-macos-arm64.tar.gz"
  version "0.8.0"
  sha256 "4814c031a193fa2a0bd407289b40a671d77f1b6c218e49d7c4412b88eb4e369f"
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
