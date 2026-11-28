class Makeroom < Formula
  desc "See what is filling your Mac, and clear what is safe to clear"
  homepage "https://github.com/sillanaresh/space-cleanup"
  url "https://registry.npmjs.org/makeroom/-/makeroom-0.3.0.tgz"
  sha256 "50b0d9106c1ab8c77074c1f7e5e46142fbd8f18a973c7215dd299de08f07340f"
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
