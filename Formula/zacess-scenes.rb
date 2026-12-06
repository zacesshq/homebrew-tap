# Homebrew formula for Zacess Scenes 1.1.1, for Formula/zacess-scenes.rb in the zacesshq/homebrew-tap
# repository. Each SHA256_ placeholder is the sum from the matching .sha256 file attached to the
# v1.1.1 release; packaging/fill-checksums.sh fills them in. The next release changes the version
# in the four URLs and the four sums.
class ZacessScenes < Formula
  desc "Calm animated scenes for the terminal in the ten Zacess accessible themes"
  homepage "https://zacess.com"
  version "1.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zacesshq/scenes/releases/download/v1.1.1/zacess-scenes-v1.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "dbe051cc54a83a559223d84edc2c8428a4e5b646c2dbcd6ebd4bdb875d485255"
    end
    on_intel do
      url "https://github.com/zacesshq/scenes/releases/download/v1.1.1/zacess-scenes-v1.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "973ff5bf9e64393756b541426329d6ebd55896ae6db689c6f30f4b09e3d6bd5f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zacesshq/scenes/releases/download/v1.1.1/zacess-scenes-v1.1.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "29b87a701ab7ac8f7cc04dec910afb3a6ced0e67d8e8eeb333d6fbc21f95c503"
    end
    on_intel do
      url "https://github.com/zacesshq/scenes/releases/download/v1.1.1/zacess-scenes-v1.1.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a2ba03e7531e32987199e5474a09a79e3fd31d0b1fc2643425506edaa2146ebd"
    end
  end

  def install
    bin.install "zacess-scenes"
    doc.install "README.md", "CHANGELOG.md", "ACCESSIBILITY.md", "NOTICE.md"
  end

  test do
    assert_match "zacess-scenes #{version}", shell_output("#{bin}/zacess-scenes --version")
    system bin/"zacess-scenes", "sea", "--headless", "--frames", "1", "--size", "20x8", "--theme", "deep-dark"
  end
end
