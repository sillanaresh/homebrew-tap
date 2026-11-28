class Makeroom < Formula
  desc "See what is filling your Mac, and clear what is safe to clear"
  homepage "https://github.com/sillanaresh/makeroom"
  url "https://registry.npmjs.org/makeroom/-/makeroom-0.3.3.tgz"
  sha256 "009d5247916c80047b9fb6fc1a40d1d7c243632d91faff2f07432053e3fe1064"
  license "MIT"

  depends_on :macos
  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/makeroom --version")
    assert_match "made-up", shell_output("#{bin}/makeroom --demo --plain")
  end
end
