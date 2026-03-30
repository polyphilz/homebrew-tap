class Glance < Formula
  desc "Standalone Git diff review TUI powered by Neovim"
  homepage "https://github.com/polyphilz/glance"
  url "https://github.com/polyphilz/glance/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "b73cb5f009dde18874568b891a273fcd369ba730f55dc155d86d979039740d56"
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
