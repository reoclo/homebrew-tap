class Reoclo < Formula
  desc "Reoclo CLI"
  homepage "https://reoclo.com"
  version "0.127.2"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/reoclo/cli/releases/download/v0.127.2/reoclo-darwin-x64"
      sha256 "ba071ab2fb56b57cf6f56ea35efe504689635fd28822bd32148fc8974f8970c5"
    end
    on_arm do
      url "https://github.com/reoclo/cli/releases/download/v0.127.2/reoclo-darwin-arm64"
      sha256 "8c748a574c3ab73f1087c6f74e7c6ac8c7bd50fae4036c8c6ad72ea4c4906150"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/reoclo/cli/releases/download/v0.127.2/reoclo-linux-x64"
      sha256 "2d51ee75543960b1f940fd2df53c766b5ba064517f1444043ce28c811aa1607e"
    end
    on_arm do
      url "https://github.com/reoclo/cli/releases/download/v0.127.2/reoclo-linux-arm64"
      sha256 "428b4c455aeca05f2d13fa9a25a36794056b7b2d2992ee0fc48d02b6454a2cee"
    end
  end

  def install
    bin.install Dir["reoclo-*"].first => "reoclo"
    bin.install_symlink "reoclo" => "rc"
  end

  test do
    assert_match(/^0.127.2$/, shell_output("#{bin}/reoclo --version").strip)
    assert_match(/^0.127.2$/, shell_output("#{bin}/rc --version").strip)
  end
end
