class Voidhash < Formula
  desc "Manage your Voidhash projects from the terminal"
  homepage "https://voidhash.com/docs/cli"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/voidhashcom/voidhash/releases/download/cli-v0.6.0/voidhash_0.6.0_darwin_arm64.tar.gz"
      sha256 "c43028508f38bcc3bb62105b20077777d4cf02657377c91ee2844bae81db9f4a"
    end
    on_intel do
      url "https://github.com/voidhashcom/voidhash/releases/download/cli-v0.6.0/voidhash_0.6.0_darwin_amd64.tar.gz"
      sha256 "c200222c5eaf0d8489d88ba0c23a922511864b4649ef13c93abadea69b78735a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/voidhashcom/voidhash/releases/download/cli-v0.6.0/voidhash_0.6.0_linux_arm64.tar.gz"
      sha256 "9f18c0f160fc16afb4ec29d9bb6b2e88e193631096220a36d1e54000da23ae1f"
    end
    on_intel do
      url "https://github.com/voidhashcom/voidhash/releases/download/cli-v0.6.0/voidhash_0.6.0_linux_amd64.tar.gz"
      sha256 "4d86286e76ac7e6ebe0015ff74652df1fe7fcd4ba255ba1ea9545e8eab46691b"
    end
  end

  def install
    # The CLI looks for its screen beside itself; only the CLI goes on PATH.
    libexec.install "voidhash", "voidhash-tui"
    bin.install_symlink libexec/"voidhash"
    bash_completion.install "completions/voidhash.bash" => "voidhash"
    zsh_completion.install "completions/_voidhash"
    fish_completion.install "completions/voidhash.fish"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/voidhash --version")
  end
end
