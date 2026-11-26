cask "tuicommander" do
  version "2.1.2"
  sha256 "f35dab65f625b180e66134a973234b1b5bc8c4bf44be481a1304803c25ff6817"

  url "https://github.com/sstraus/tuicommander/releases/download/v#{version}/TUICommander_aarch64.app.tar.gz"
  name "TUICommander"
  desc "Desktop terminal orchestrator for running AI coding agents in parallel"
  homepage "https://github.com/sstraus/tuicommander"

  depends_on arch: :arm64
  depends_on :macos

  app "TUICommander.app"
end
