# Homebrew formula for Zacess Profile 1.0.1, for Formula/zacess-profile.rb in the zacesshq/homebrew-tap
# repository. Each SHA256_ placeholder is the sum from the matching .sha256 file attached to the
# v1.0.1 release; packaging/fill-checksums.sh fills them in. The next release changes the version
# in the four URLs and the four sums.
class ZacessProfile < Formula
  desc "One accessibility profile for every app, checked for contrast and colour vision"
  homepage "https://zacess.com"
  version "1.0.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/zacesshq/profile/releases/download/v1.0.1/zacess-profile-v1.0.1-aarch64-apple-darwin.tar.gz"
      sha256 "49862290c8a0151d6a120c044bd9db3872d2a55e7d96d6e15cdf3ec1a8ab0ea0"
    end
    on_intel do
      url "https://github.com/zacesshq/profile/releases/download/v1.0.1/zacess-profile-v1.0.1-x86_64-apple-darwin.tar.gz"
      sha256 "9b3558ed6f7f24be6201afe59c7aae417a54313830cc893aad63d68323207cd3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zacesshq/profile/releases/download/v1.0.1/zacess-profile-v1.0.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b6d454a9df41a519f30ce39732e05c06b4f2184316ff3428f384ad632d707aee"
    end
    on_intel do
      url "https://github.com/zacesshq/profile/releases/download/v1.0.1/zacess-profile-v1.0.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4074cf3d0233cd617134af141875627a9e551142217f1b2a3435a7f19c61b681"
    end
  end

  def install
    bin.install "zprf"
    pkgshare.install "profiles", "spec"
    doc.install "README.md", "CHANGELOG.md", "ACCESSIBILITY.md", "ROADMAP.md", "NOTICE"
  end

  def caveats
    <<~EOS
      The ten starter profiles are in:
        #{opt_pkgshare}/profiles
    EOS
  end

  test do
    assert_match "zprf #{version}", shell_output("#{bin}/zprf --version")
    assert_match "pass", shell_output("#{bin}/zprf check #{pkgshare}/profiles/zacess-dark.toml")
    system bin/"zprf", "render", pkgshare/"profiles/zacess-dark.toml", "--target", "all", "--out", testpath/"out"
    assert_path_exists testpath/"out/kitty/zacess-dark.conf"
  end
end
