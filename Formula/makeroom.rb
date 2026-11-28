class Makeroom < Formula
  desc "See what is filling your Mac, and clear what is safe to clear"
  homepage "https://github.com/sillanaresh/makeroom"
  url "https://registry.npmjs.org/makeroom/-/makeroom-0.3.2.tgz"
  sha256 "4cd0c42d1338435533e44924c2ccbde88738a639e3f81693ba432be5ee9fe9da"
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
