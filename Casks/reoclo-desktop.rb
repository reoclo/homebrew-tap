cask "reoclo-desktop" do
  version "0.10.1"
  sha256 "e43aa64b6b49a51ffecc8a131afb98bb5d6036340b42f4df02f7990182276ab5"

  url "https://github.com/reoclo/desktop/releases/download/v0.10.1/Reoclo-0.10.1.dmg"
  name "Reoclo"
  desc "Native menu bar app for Reoclo tunnels"
  homepage "https://reoclo.com"

  auto_updates true
  depends_on macos: ">= :ventura"
  depends_on formula: "reoclo/tap/reoclo"

  app "Reoclo.app"

  zap trash: [
    "~/Library/Application Support/Reoclo",
    "~/Library/LaunchAgents/com.reoclo.desktop.plist",
  ]
end
