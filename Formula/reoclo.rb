class Reoclo < Formula
  desc "Reoclo CLI"
  homepage "https://reoclo.com"
  version "0.128.0"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/reoclo/cli/releases/download/v0.128.0/reoclo-darwin-x64"
      sha256 "1cdc6c5924a8ee4e7a8574531a2051f300d160ac75c94a46c8e51f8da8df6e10"
    end
    on_arm do
      url "https://github.com/reoclo/cli/releases/download/v0.128.0/reoclo-darwin-arm64"
      sha256 "8958ba795f77dd3007202855f95b71ce6bf0b5d42ff344883a593566ecfb92eb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/reoclo/cli/releases/download/v0.128.0/reoclo-linux-x64"
      sha256 "d3ee9e2f7792e7bad1256142280f3a33a0596c7ac738c20acfbd349dd8867208"
    end
    on_arm do
      url "https://github.com/reoclo/cli/releases/download/v0.128.0/reoclo-linux-arm64"
      sha256 "35d55c4fa900f3b4212cc74ac4df17ade2470c4206520030e6d82b516ec07701"
    end
  end

  def install
    bin.install Dir["reoclo-*"].first => "reoclo"
    bin.install_symlink "reoclo" => "rc"
  end

  test do
    assert_match(/^0.128.0$/, shell_output("#{bin}/reoclo --version").strip)
    assert_match(/^0.128.0$/, shell_output("#{bin}/rc --version").strip)
  end
end
