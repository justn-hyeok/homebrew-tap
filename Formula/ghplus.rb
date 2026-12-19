class Ghplus < Formula
  desc "Select a GitHub CLI account per checkout and inspect pull requests and CI"
  homepage "https://github.com/justn-hyeok/ghplus"
  url "https://github.com/justn-hyeok/ghplus/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "65a0babc6236cd45a17c2af1d93cc809ba117995fd7da994b5e3f326c9e7ff3d"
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
    assert_equal version.to_s, JSON.parse(shell_output("#{bin}/ghp schema")).fetch("version")
    assert_empty shell_output("#{bin}/ghplus profile list")
  end
end
