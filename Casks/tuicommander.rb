cask "tuicommander" do
  version "2.1.6"
  sha256 "cd8d03afe01a8791851ad603ad05c9ca3886ca3b62eeb061ea99ec1e57519c28"

  url "https://github.com/sstraus/tuicommander/releases/download/v#{version}/TUICommander_aarch64.app.tar.gz"
  name "TUICommander"
  desc "Desktop terminal orchestrator for running AI coding agents in parallel"
  homepage "https://github.com/sstraus/tuicommander"

  depends_on arch: :arm64
  depends_on :macos

  app "TUICommander.app"
end
