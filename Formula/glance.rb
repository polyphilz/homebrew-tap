class Glance < Formula
  desc "Standalone Git diff review TUI powered by Neovim"
  homepage "https://github.com/polyphilz/glance"
  url "https://github.com/polyphilz/glance/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "3ee0a63837ab3c75a13f76f2ce7e5195bead6068983f5d1fba517cd80d21c13c"
  license "MIT"

  depends_on "neovim"
  uses_from_macos "git"

  def install
    libexec.install "bin", "lua", "plugin", "VERSION"
    bin.install_symlink libexec/"bin/glance"
  end

  test do
    assert_match "glance #{version}", shell_output("#{bin}/glance --version").strip
  end
end
