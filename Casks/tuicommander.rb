cask "tuicommander" do
  version "2.1.1"
  sha256 "9a0bca9224f3d958ee4085a36e21ca17878d07f3cd1b2c7e9a2cab8c13f7ed34"

  url "https://github.com/sstraus/tuicommander/releases/download/v#{version}/TUICommander_aarch64.app.tar.gz"
  name "TUICommander"
  desc "Desktop terminal orchestrator for running AI coding agents in parallel"
  homepage "https://github.com/sstraus/tuicommander"

  depends_on arch: :arm64
  depends_on :macos

  app "TUICommander.app"
end
