class Reoclo < Formula
  desc "Reoclo CLI"
  homepage "https://reoclo.com"
  version "0.124.1"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/reoclo/cli/releases/download/v0.124.1/reoclo-darwin-x64"
      sha256 "e984813d9718f27062df92cc7a4e6b66567b19451d1aa9df769599d0468664a9"
    end
    on_arm do
      url "https://github.com/reoclo/cli/releases/download/v0.124.1/reoclo-darwin-arm64"
      sha256 "301a599c9b81315d4bc1feec1319ef6d4232254af7ebeacd9ce7ef8f1be00fed"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/reoclo/cli/releases/download/v0.124.1/reoclo-linux-x64"
      sha256 "e7c1eca332020e30f8fa6e1deb0a69ebf073b3d03ecd52efabfdc923ce08ba3a"
    end
    on_arm do
      url "https://github.com/reoclo/cli/releases/download/v0.124.1/reoclo-linux-arm64"
      sha256 "56dd21fee06b094c24ff95ac417442d3e8404817796f6818c81f19877623c1af"
    end
  end

  def install
    bin.install Dir["reoclo-*"].first => "reoclo"
    bin.install_symlink "reoclo" => "rc"
  end

  test do
    assert_match(/^0.124.1$/, shell_output("#{bin}/reoclo --version").strip)
    assert_match(/^0.124.1$/, shell_output("#{bin}/rc --version").strip)
  end
end
