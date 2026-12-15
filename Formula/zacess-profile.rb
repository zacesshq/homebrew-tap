# Homebrew formula for Zacess Profile 1.1.0, for Formula/zacess-profile.rb in the zacesshq/homebrew-tap
# repository. Each SHA256_ placeholder is the sum from the matching .sha256 file attached to the
# v1.1.0 release; packaging/fill-checksums.sh fills them in. The next release changes the version
# in the four URLs and the four sums.
class ZacessProfile < Formula
  desc "One accessibility profile for every app, checked for contrast and colour vision"
  homepage "https://zacess.com"
  version "1.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/zacesshq/profile/releases/download/v1.1.0/zacess-profile-v1.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "19f58f6ab79b6ffdc48a6a5b8d49d36616ce2f8717997346233c83576750fb03"
    end
    on_intel do
      url "https://github.com/zacesshq/profile/releases/download/v1.1.0/zacess-profile-v1.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "1a8ad0b65f7a503361e60bed69f38f2f74283ac1de2e894da551835049cd5ece"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zacesshq/profile/releases/download/v1.1.0/zacess-profile-v1.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5804e56594661329f8105c9c3c551a45f231cc148e349f199cc8d4ccf54af635"
    end
    on_intel do
      url "https://github.com/zacesshq/profile/releases/download/v1.1.0/zacess-profile-v1.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1228712a3a3ee3754cd84730e0dd86034e368ea05a4bc0bf2bf46a4996056024"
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
