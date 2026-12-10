class Ego < Formula
  desc "Provider-agnostic coding agent harness"
  homepage "https://github.com/sstraus/ego"
  version "0.5.2"
  license "Apache-2.0"
  on_macos do
    on_arm do
      url "https://github.com/sstraus/ego/releases/download/v0.5.2/ego-aarch64-apple-darwin.tar.gz"
      sha256 "6e2afd52cee28ac2c7040fb40d0827fc142e187d39aaf4096adb38c4eed43033"
    end
    on_intel do
      url "https://github.com/sstraus/ego/releases/download/v0.5.2/ego-x86_64-apple-darwin.tar.gz"
      sha256 "53ab1dc7e7d2f6c71770730a65e8332de4ded9b174de547a0cc58f7fdfe51fa5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/sstraus/ego/releases/download/v0.5.2/ego-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f5b94dc720e06bded9a4e0d89a706d3c62300985783328469ee5b635aa20e90b"
    end
    on_intel do
      url "https://github.com/sstraus/ego/releases/download/v0.5.2/ego-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b8015a611bcc668178490422d43471ef48924f5ef03e7dc7cd89670f2db5c2fb"
    end
  end

  def install
    bin.install "ego"
    bash_completion.install "completions/ego.bash" => "ego"
    zsh_completion.install "completions/_ego"
    fish_completion.install "completions/ego.fish"
    (pkgshare/"completions").install "completions/_ego.ps1", "completions/ego.elv"
  end

  def caveats
    <<~TEXT
      ego stores nothing until first use; user state goes to ~/.ego (or $EGO_HOME).
      First setup:
        1. Make one provider usable: export its API key (for example
           ANTHROPIC_API_KEY or OPENAI_API_KEY), run `ego auth login PROVIDER`
           for a subscription, or start a local Ollama.
        2. Run `ego setup` to review providers and save defaults, or run `ego`
           in a repository to choose a model.
    TEXT
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ego --version")
  end
end
