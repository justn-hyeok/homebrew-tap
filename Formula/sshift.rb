class Sshift < Formula
  desc "Preview terminal input locally over SSH"
  homepage "https://github.com/justn-hyeok/sshift"
  url "https://github.com/justn-hyeok/sshift/releases/download/v0.2.6/sshift-0.2.6-macos-arm64.tar.gz"
  sha256 "1fd64043fde27a3c3ae04e465c688816820ed8b836aedcf91b430b6c114d4d06"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    plugin = libexec/"sshift"
    source = buildpath/"herdr/sshift"
    mod_json = (source/"mod.json").exist? ? source/"mod.json" : buildpath/"mod.json"
    cli = (buildpath/"bin/sshift").exist? ? buildpath/"bin/sshift" : buildpath/"sshift"
    plugin.install source/"main.js", mod_json
    (plugin/"bin").install cli
    prefix.install "THIRD-PARTY-NOTICES.md"
    bin.install_symlink plugin/"bin/sshift"
  end

  def caveats
    <<~CAVEATS
      To install the Herdr plugin, link it into your Herdr mods directory:
        mods="${HERDR_APP_HOME:-$HOME/.config/herdr-app}/mods"
        mkdir -p "$mods"
        ln -s #{opt_libexec}/sshift "$mods/"
    CAVEATS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sshift --version")
    assert_predicate libexec/"sshift/main.js", :exist?
    assert_predicate libexec/"sshift/mod.json", :exist?
    assert_predicate libexec/"sshift/bin/sshift", :executable?
    assert_predicate prefix/"THIRD-PARTY-NOTICES.md", :exist?
  end
end
