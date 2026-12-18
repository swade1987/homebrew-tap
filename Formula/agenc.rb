class Agenc < Formula
  desc "Run Claude Code agents as missions in tmux or Rex, from the Mac or the iPhone"
  homepage "https://github.com/swade1987/agenc"
  url "https://github.com/swade1987/agenc/archive/refs/tags/v0.19.1.tar.gz"
  sha256 "f308332455336f8bb2a6e0b19f81812dca99b3933e32e8eb7602c889304dbe76"
  license "AGPL-3.0-only"

  depends_on "go" => :build
  depends_on "fzf"
  depends_on "gh"
  depends_on "tmux"

  def install
    # The agent quick reference is generated from the command tree and embedded
    # into the binary. The generator itself compiles the package that embeds it,
    # so an empty file has to exist first, as the Makefile's genprime target does.
    touch "internal/claudeconfig/prime_content.md"
    system "go", "run", "./cmd/genprime"

    ENV["CGO_ENABLED"] = "0"
    # std_go_args already adds -s -w.
    ldflags = "-X github.com/odyssey/agenc/internal/version.Version=#{version}"
    system "go", "build", *std_go_args(ldflags:)
  end

  def caveats
    <<~EOS
      If the AgenC server is already running, it is still on the old version.
      Restart it to pick up this one:
        agenc server restart

      To run missions as native Rex tabs instead of tmux windows, see:
        https://github.com/swade1987/agenc/blob/main/docs/configuration.md
    EOS
  end

  test do
    assert_match "agenc version #{version}", shell_output("#{bin}/agenc version")
  end
end
