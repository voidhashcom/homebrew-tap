class Voidhash < Formula
  desc "Manage your Voidhash projects from the terminal"
  homepage "https://voidhash.com/docs/cli"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/voidhashcom/voidhash/releases/download/cli-v0.4.0/voidhash_0.4.0_darwin_arm64.tar.gz"
      sha256 "39674d16da88bd0f44b8f8757f4c6b097f98dbc62ef51c2c01beb0b8a9952a08"
    end
    on_intel do
      url "https://github.com/voidhashcom/voidhash/releases/download/cli-v0.4.0/voidhash_0.4.0_darwin_amd64.tar.gz"
      sha256 "8af559b533c8f9c14502d93ef4594f6768ecce7f691dc35dfe8e1ce4060afa36"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/voidhashcom/voidhash/releases/download/cli-v0.4.0/voidhash_0.4.0_linux_arm64.tar.gz"
      sha256 "944132ed1159b6eb60f3c8f75b648db83810a72f0e7a5fbde5e315b600c6664d"
    end
    on_intel do
      url "https://github.com/voidhashcom/voidhash/releases/download/cli-v0.4.0/voidhash_0.4.0_linux_amd64.tar.gz"
      sha256 "0e38d2b728d35591f5fb02693a155ae462de5b9263c588f6d1de93f2fe02ba87"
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
