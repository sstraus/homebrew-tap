cask "tuicommander" do
  version "2.1.5"
  sha256 "29c2aa964ced68b35872424a1bb3b9356fa3f4f4668765d509e6aa6073a16377"

  url "https://github.com/sstraus/tuicommander/releases/download/v#{version}/TUICommander_aarch64.app.tar.gz"
  name "TUICommander"
  desc "Desktop terminal orchestrator for running AI coding agents in parallel"
  homepage "https://github.com/sstraus/tuicommander"

  depends_on arch: :arm64
  depends_on :macos

  app "TUICommander.app"
end
