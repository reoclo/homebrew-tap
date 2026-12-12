class Reoclo < Formula
  desc "Reoclo CLI"
  homepage "https://reoclo.com"
  version "0.127.1"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/reoclo/cli/releases/download/v0.127.1/reoclo-darwin-x64"
      sha256 "34a57f7afda6d2d160f43279a296e830d31326c945970a9d15e564952ba1ebca"
    end
    on_arm do
      url "https://github.com/reoclo/cli/releases/download/v0.127.1/reoclo-darwin-arm64"
      sha256 "f0856701a8aeaa76a97081e535dcd4ba2c256941664b6b071b588d3c02c2d764"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/reoclo/cli/releases/download/v0.127.1/reoclo-linux-x64"
      sha256 "4d58991caf72ac5c2ea4041ef185583b141cdf59ea6853df10a53188dab75514"
    end
    on_arm do
      url "https://github.com/reoclo/cli/releases/download/v0.127.1/reoclo-linux-arm64"
      sha256 "06bf11beb7d81e2372647432dc61c5464741790e5787c4544634af4614bcccb2"
    end
  end

  def install
    bin.install Dir["reoclo-*"].first => "reoclo"
    bin.install_symlink "reoclo" => "rc"
  end

  test do
    assert_match(/^0.127.1$/, shell_output("#{bin}/reoclo --version").strip)
    assert_match(/^0.127.1$/, shell_output("#{bin}/rc --version").strip)
  end
end
