class EbsAgent < Formula
  desc "Cross-platform backup agent for Eight.ly Backup Server"
  homepage "https://eight.ly"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/imogenlabs/eightly-backup-server/releases/download/v0.5.1/ebs-agent-darwin-arm64"
      sha256 "702addb8aeb837a59d32a3ab22d11aa985959f5ac00fdae338256769257ae028"
    end
    on_intel do
      url "https://github.com/imogenlabs/eightly-backup-server/releases/download/v0.5.1/ebs-agent-darwin-amd64"
      sha256 "1b65213aa99c7b623d6b8923c64113a75eb52df23dca583bdde62032d66830f5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/imogenlabs/eightly-backup-server/releases/download/v0.5.1/ebs-agent-linux-arm64"
      sha256 "c1f18c696920e760da12cbdc6f032f0d5ab3a706f40bb47e45a4bd9c82a197d9"
    end
    on_intel do
      url "https://github.com/imogenlabs/eightly-backup-server/releases/download/v0.5.1/ebs-agent-linux-amd64"
      sha256 "66ce27febccfc3bd90cd77d9841837d89a89e7aee07cde16e688a7d348302293"
    end
  end

  def install
    # The downloaded asset is the bare binary; install it as `ebs-agent`.
    bin.install Dir["ebs-agent-*"].first => "ebs-agent"
  end

  test do
    # Running with no subcommand prints usage and exits 2.
    assert_match "usage", shell_output("#{bin}/ebs-agent 2>&1", 2)
  end
end
