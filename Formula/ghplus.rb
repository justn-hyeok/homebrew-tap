class Ghplus < Formula
  desc "Select a GitHub CLI account per checkout and inspect pull requests and CI"
  homepage "https://github.com/justn-hyeok/ghplus"
  url "https://github.com/justn-hyeok/ghplus/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "1fdf7c0e5ce03a8cacfc51a27e5d42e7899ab4bfc5085965b37e318464349496"
  license "MIT"

  depends_on "go" => :build
  depends_on "gh"
  uses_from_macos "git"

  def install
    target = "."
    target = "./cmd/ghplus" if (buildpath/"cmd/ghplus/main.go").exist?
    system "go", "build", *std_go_args, target
    bin.install_symlink "ghplus" => "ghp"
  end

  test do
    ENV["XDG_CONFIG_HOME"] = testpath
    help = shell_output("#{bin}/ghplus --help")
    assert_match "ghplus profile add", help
    assert_equal help, shell_output("#{bin}/ghp --help")
    assert_equal version.to_s, JSON.parse(shell_output("#{bin}/ghp schema")).fetch("version")
    assert_empty shell_output("#{bin}/ghplus profile list")
  end
end
