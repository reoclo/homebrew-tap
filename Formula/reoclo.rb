class Reoclo < Formula
  desc "Reoclo CLI"
  homepage "https://reoclo.com"
  version "0.130.0"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/reoclo/cli/releases/download/v0.130.0/reoclo-darwin-x64"
      sha256 "fc06720900def82082783068fe6d8a11e454e099cbdd9a2e59caf9515c0c7a58"
    end
    on_arm do
      url "https://github.com/reoclo/cli/releases/download/v0.130.0/reoclo-darwin-arm64"
      sha256 "de2d4fd09d878a8dd5760da87d8e3a82b6a6b67165cc870939d24a1f843ec4e7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/reoclo/cli/releases/download/v0.130.0/reoclo-linux-x64"
      sha256 "c63e6ecf5c129d9fc8159e8387a27f092034b3a15459790f3ad2da283055c5a1"
    end
    on_arm do
      url "https://github.com/reoclo/cli/releases/download/v0.130.0/reoclo-linux-arm64"
      sha256 "9fcf0f4121b2ea5e745185f370deb981845d582c625b440d21b3eeb21f194d56"
    end
  end

  def install
    bin.install Dir["reoclo-*"].first => "reoclo"
    bin.install_symlink "reoclo" => "rc"
  end

  test do
    assert_match(/^0.130.0$/, shell_output("#{bin}/reoclo --version").strip)
    assert_match(/^0.130.0$/, shell_output("#{bin}/rc --version").strip)
  end
end
