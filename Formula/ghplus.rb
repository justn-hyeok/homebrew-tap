class Ghplus < Formula
  desc "Select a GitHub CLI account per checkout and inspect pull requests and CI"
  homepage "https://github.com/justn-hyeok/ghplus"
  url "https://github.com/justn-hyeok/ghplus/archive/e03057dbc67d230ca373e477c07712549ce22c3f.tar.gz"
  version "0.1.0-pre.1"
  sha256 "2333abd80e33b096305e5721fd3755b05888efb3333e24bb55837940a32f046b"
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
