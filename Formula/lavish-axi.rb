class LavishAxi < Formula
  desc "Editor for HTML artifacts"
  homepage "https://github.com/kunchenguid/lavish-axi"
  url "https://registry.npmjs.org/lavish-axi/-/lavish-axi-0.1.101.tgz"
  sha256 "54a78015ff3ded8ca185471035734954756abfae40f0d689fadfe92a0d213522"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lavish-axi --version")
  end
end
