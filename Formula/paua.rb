# Template for the Homebrew formula. The release workflow fills in the @...@ values and commits
# the result to the tap repository as Formula/paua.rb.
class Paua < Formula
  desc "Colourful terminal for GNOME"
  homepage "https://github.com/gregbacchus/paua-terminal"
  version "0.3.1"

  license "MIT"

  depends_on :linux

  on_intel do
    url "https://github.com/gregbacchus/paua-terminal/releases/download/v0.3.1/paua-0.3.1-linux-x86_64.tar.gz"
    sha256 "5ba7b34f8c00a80867f286058701b4a4aa7bebc312d41b0872e15430d425e51d"
  end

  on_arm do
    url "https://github.com/gregbacchus/paua-terminal/releases/download/v0.3.1/paua-0.3.1-linux-aarch64.tar.gz"
    sha256 "388344ca60870ec59a819f618d6367648e28d54dc247d3a7ec537c669cb2953a"
  end

  def install
    bin.install "paua"
  end

  def caveats
    <<~EOS
      Paua uses the system GTK 4 and libadwaita (Ubuntu 24.04 or newer, or a similar GNOME distro):
        sudo apt install libgtk-4-1 libadwaita-1-0

      First run: pick your fonts, write a config and add Paua to the GNOME overview with
        paua setup
    EOS
  end

  test do
    assert_match "colourful terminal", shell_output("#{bin}/paua --help")
  end
end
