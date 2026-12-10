class Reoclo < Formula
  desc "Reoclo CLI"
  homepage "https://reoclo.com"
  version "0.125.0"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/reoclo/cli/releases/download/v0.125.0/reoclo-darwin-x64"
      sha256 "3c3ad3755d086c6f466a3df39fd0e039fbe58748eaf78dfec3ea0413fa8a6b66"
    end
    on_arm do
      url "https://github.com/reoclo/cli/releases/download/v0.125.0/reoclo-darwin-arm64"
      sha256 "62f70701446ca922571ce8c663df92d705452449edf4527068e9847cf5734733"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/reoclo/cli/releases/download/v0.125.0/reoclo-linux-x64"
      sha256 "91ddeb1134f1599115f161173e5c61167fcae1b04e91dec18f360421f634494d"
    end
    on_arm do
      url "https://github.com/reoclo/cli/releases/download/v0.125.0/reoclo-linux-arm64"
      sha256 "c8f910a65488f6e397e7ad20ac7c773a0546d1c681a599e4b020b33b69b6c8e9"
    end
  end

  def install
    bin.install Dir["reoclo-*"].first => "reoclo"
    bin.install_symlink "reoclo" => "rc"
  end

  test do
    assert_match(/^0.125.0$/, shell_output("#{bin}/reoclo --version").strip)
    assert_match(/^0.125.0$/, shell_output("#{bin}/rc --version").strip)
  end
end
