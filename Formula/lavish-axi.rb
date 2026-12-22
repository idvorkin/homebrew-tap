class LavishAxi < Formula
  desc "Editor for HTML artifacts"
  homepage "https://github.com/kunchenguid/lavish-axi"
  url "https://registry.npmjs.org/lavish-axi/-/lavish-axi-0.1.103.tgz"
  sha256 "8e247c429834ca99ed12e2e370237e0c5c4643b25f2c9465a91a2dcfe9ec2169"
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
