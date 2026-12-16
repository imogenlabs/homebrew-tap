class EbsAgent < Formula
  desc "Cross-platform backup agent for Eight.ly Backup Server"
  homepage "https://eight.ly"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/imogenlabs/eightly-backup-server/releases/download/v0.6.0/ebs-agent-darwin-arm64"
      sha256 "1de0cfa4cf4b7596ddaacee1248e6ce31805045413b845a7c62775b5f84f8743"
    end
    on_intel do
      url "https://github.com/imogenlabs/eightly-backup-server/releases/download/v0.6.0/ebs-agent-darwin-amd64"
      sha256 "6b1e804528444c9ec8102d3c89c811a756422ccc99ef2fd2df930d833ed48096"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/imogenlabs/eightly-backup-server/releases/download/v0.6.0/ebs-agent-linux-arm64"
      sha256 "581a5af78ab7b26906eab15f751e44d4b803b7b0ca41458fb2ae221a89202894"
    end
    on_intel do
      url "https://github.com/imogenlabs/eightly-backup-server/releases/download/v0.6.0/ebs-agent-linux-amd64"
      sha256 "5532274f6b1aea1638852086c268c52c4b18efbe9c004c66e846c9ac5bd42167"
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
