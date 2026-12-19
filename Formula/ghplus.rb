class Ghplus < Formula
  desc "Select a GitHub CLI account per checkout and inspect pull requests and CI"
  homepage "https://github.com/justn-hyeok/ghplus"
  url "https://github.com/justn-hyeok/ghplus/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "8eccce8a676747521c1da85a61d18175fc2ebeb4272b9c3f45b093cfee349d69"
  license "MIT"

  depends_on "go" => :build
  depends_on "gh"
  uses_from_macos "git"

  def install
    system "go", "build", *std_go_args, "."
    bin.install_symlink "ghplus" => "ghp"
  end

  test do
    ENV["XDG_CONFIG_HOME"] = testpath
    help = shell_output("#{bin}/ghplus --help")
    assert_match "ghplus profile add", help
    assert_equal help, shell_output("#{bin}/ghp --help")
    assert_empty shell_output("#{bin}/ghplus profile list")
  end
end
