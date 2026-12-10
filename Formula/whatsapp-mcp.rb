class WhatsappMcp < Formula
  desc "MCP server that reads WhatsApp desktop chats and places reply drafts"
  homepage "https://github.com/swade1987/whatsapp-mcp"
  url "https://github.com/swade1987/whatsapp-mcp/archive/refs/tags/v1.0.0.tar.gz"
  # PLACEHOLDER: v1.0.0 is not released yet. The bump workflow replaces this with the real checksum.
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"
  license "MIT"

  depends_on "go" => :build
  depends_on "ffmpeg"
  depends_on :macos
  depends_on "whisper.cpp"

  def install
    # cgo: drafting uses the macOS Accessibility API.
    ENV["CGO_ENABLED"] = "1"
    common = "github.com/swade1987/whatsapp-mcp/pkg/common"
    ldflags = %W[
      -X #{common}.SUMMARY=v#{version}
      -X #{common}.VERSION=v#{version}
    ]
    system "go", "build", *std_go_args(ldflags:)

    # The hourly backup launcher runs whatsapp-mcp through the stable Homebrew path, not the
    # versioned Cellar path, so it keeps working after `brew upgrade`.
    ENV["CGO_ENABLED"] = "0"
    launcher_ldflags = "-X main.target=#{HOMEBREW_PREFIX}/bin/whatsapp-mcp"
    system "go", "build", *std_go_args(output: libexec/"whatsapp-mcp-backup", ldflags: launcher_ldflags),
           "./cmd/whatsapp-mcp-backup"
  end

  def caveats
    <<~EOS
      To download the transcription model, register whatsapp-mcp with your MCP client,
      install the hourly backup job and see which macOS permissions to grant, run:
        whatsapp-mcp setup

      Installation guide:
        https://github.com/swade1987/whatsapp-mcp/blob/main/docs/installation.md
    EOS
  end

  test do
    assert_match "version v#{version}", shell_output("#{bin}/whatsapp-mcp --version")
    assert_path_exists libexec/"whatsapp-mcp-backup"
  end
end
