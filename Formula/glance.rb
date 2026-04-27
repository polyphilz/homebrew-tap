class Glance < Formula
  desc "Standalone Git diff review TUI powered by Neovim"
  homepage "https://github.com/polyphilz/glance"
  url "https://github.com/polyphilz/glance/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "258a08030e620faa1910b2d29f49898619cd98595ee16cffaf8364a2f4a6e1d1"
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
