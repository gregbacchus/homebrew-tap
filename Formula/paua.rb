# Template for the Homebrew formula. The release workflow fills in the @...@ values and commits
# the result to the tap repository as Formula/paua.rb.
class Paua < Formula
  desc "Colourful terminal for GNOME"
  homepage "https://github.com/gregbacchus/paua-terminal"
  version "0.3.0"

  license "MIT"

  depends_on :linux

  on_intel do
    url "https://github.com/gregbacchus/paua-terminal/releases/download/v0.3.0/paua-0.3.0-linux-x86_64.tar.gz"
    sha256 "09d000bcc5d2c5d9be945dcb1ed728d1d21a1688cc8aaddbb09b8db235487107"
  end

  on_arm do
    url "https://github.com/gregbacchus/paua-terminal/releases/download/v0.3.0/paua-0.3.0-linux-aarch64.tar.gz"
    sha256 "7315ab04f213d4cd08f913e7f554d994f9d51812f4c329a2666d2d84b7b47851"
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
