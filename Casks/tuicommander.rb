cask "tuicommander" do
  version "2.1.4"
  sha256 "e38a977a316eda9be72f4db0660d3c4ee3c8b5258fbf3fe26f6936f351cc635c"

  url "https://github.com/sstraus/tuicommander/releases/download/v#{version}/TUICommander_aarch64.app.tar.gz"
  name "TUICommander"
  desc "Desktop terminal orchestrator for running AI coding agents in parallel"
  homepage "https://github.com/sstraus/tuicommander"

  depends_on arch: :arm64
  depends_on :macos

  app "TUICommander.app"
end
