# Homebrew formula for Zacess Games 1.1.1, for Formula/zacess-games.rb in the zacesshq/homebrew-tap
# repository. Each SHA256_ placeholder is the sum from the matching .sha256 file attached to the
# v1.1.1 release; packaging/fill-checksums.sh fills them in. The next release changes the version
# in the four URLs and the four sums.
class ZacessGames < Formula
  desc "Fourteen original games for the terminal in the Zacess high contrast themes"
  homepage "https://zacess.com"
  version "1.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zacesshq/games/releases/download/v1.1.1/zacess-games-v1.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "658cad1682e4e9ecb443adf677741a0458b84bb95efd9cab7660b8277404b23c"
    end
    on_intel do
      url "https://github.com/zacesshq/games/releases/download/v1.1.1/zacess-games-v1.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "54275936ee0dc3efa54753e37fd3fd44852c4e3d7c08b78ce2921fa89ca1c283"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zacesshq/games/releases/download/v1.1.1/zacess-games-v1.1.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8f75c5cb2d9f1e06016001d413b1a09d7d636aef4a9840ebed56896576c0f04a"
    end
    on_intel do
      url "https://github.com/zacesshq/games/releases/download/v1.1.1/zacess-games-v1.1.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2a26d5f5f360ec03cacee8ae7829e1f6efe5cf80d3d7a8a115edbae44f48092a"
    end
  end

  def install
    bin.install "zacess-games"
    doc.install "README.md", "CHANGELOG.md", "ACCESSIBILITY.md", "NOTICE.md"
  end

  test do
    assert_match "zacess-games #{version}", shell_output("#{bin}/zacess-games --version")
    ENV["ZACESS_GAMES_STATE"] = testpath/"state"
    system bin/"zacess-games", "--headless", "trace", "--keys", "right,enter",
           "--size", "60x20", "--theme", "deep-dark"
  end
end
