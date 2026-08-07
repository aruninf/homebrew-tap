class InfinityTokenTracker < Formula
  desc "See where your AI spend goes - by task, tool, model, and project"
  homepage "https://github.com/aruninf/infinity-token-tracker"
  url "https://registry.npmjs.org/@aruninf/infinity-token-tracker/-/infinity-token-tracker-0.9.20.tgz"
  sha256 "19c176df991efcbb64f2672a7955b05211af1f264d8086dc750db638fa54fdaf"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args(keep_bin: true)
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    system "#{bin}/infinity", "status", "--version"
  end
end
