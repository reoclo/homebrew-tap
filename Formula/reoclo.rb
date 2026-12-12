class Reoclo < Formula
  desc "Reoclo CLI"
  homepage "https://reoclo.com"
  version "0.127.0"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/reoclo/cli/releases/download/v0.127.0/reoclo-darwin-x64"
      sha256 "69f9e2d6688468de3a1b9d7d75dec097025c43a8d1a30cd33352c24545b82bf8"
    end
    on_arm do
      url "https://github.com/reoclo/cli/releases/download/v0.127.0/reoclo-darwin-arm64"
      sha256 "99e30e5538ab35840f99c75a8b9793bfcbd316f9adb0f308d2fe8ffe36fbb2b4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/reoclo/cli/releases/download/v0.127.0/reoclo-linux-x64"
      sha256 "6fee6b66f553e230c6318009fd64bedf790fc3c264b754891ed15116fcea2e59"
    end
    on_arm do
      url "https://github.com/reoclo/cli/releases/download/v0.127.0/reoclo-linux-arm64"
      sha256 "862446e9bdd692d3929627fc17234f57898e8b840d608acf9211c4a13ddf0b4e"
    end
  end

  def install
    bin.install Dir["reoclo-*"].first => "reoclo"
    bin.install_symlink "reoclo" => "rc"
  end

  test do
    assert_match(/^0.127.0$/, shell_output("#{bin}/reoclo --version").strip)
    assert_match(/^0.127.0$/, shell_output("#{bin}/rc --version").strip)
  end
end
