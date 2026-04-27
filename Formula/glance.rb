class Glance < Formula
  desc "Standalone Git diff review TUI powered by Neovim"
  homepage "https://github.com/polyphilz/glance"
  url "https://github.com/polyphilz/glance/archive/refs/tags/v0.2.1.tar.gz"
  sha256 "cf298e55226d427dc754d8449bc4562e154219db75c85e554f7f22c808a15ff0"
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
