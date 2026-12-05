class Ego < Formula
  desc "Provider-agnostic coding agent harness"
  homepage "https://github.com/sstraus/ego"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sstraus/ego/releases/download/v#{version}/ego-aarch64-apple-darwin.tar.gz"
      sha256 "f8bad098d5658d61de1b2c4faad72cad4c6f1600b83f1c835786ff4ae0897676"
    end
    on_intel do
      url "https://github.com/sstraus/ego/releases/download/v#{version}/ego-x86_64-apple-darwin.tar.gz"
      sha256 "e68ea7a4e7f9dcfc9830bc6383b2832fb499089c6310a71b79e6b8827f06ab1e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sstraus/ego/releases/download/v#{version}/ego-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d417d7338b360a9526584e80981fe394d5c0c5dc665506fe882e7c82ca8d0db8"
    end
    on_intel do
      url "https://github.com/sstraus/ego/releases/download/v#{version}/ego-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1c85a2c89eaaa5f925232f7f97f15bf004c3a46d0f80fc68507d36022209aacc"
    end
  end

  def install
    bin.install "ego"
    bash_completion.install "completions/ego.bash" => "ego"
    zsh_completion.install "completions/_ego"
    fish_completion.install "completions/ego.fish"
    (pkgshare/"completions").install "completions/_ego.ps1", "completions/ego.elv"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ego --version")
  end
end
