class EbsAgent < Formula
  desc "Cross-platform backup agent for Eight.ly Backup Server"
  homepage "https://eight.ly"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/imogenlabs/eightly-backup-server/releases/download/v0.3.1/ebs-agent-darwin-arm64"
      sha256 "6add386d13d7f6d10d1658f6426c58f0715024e424a88b55b01c17fead30c3e9"
    end
    on_intel do
      url "https://github.com/imogenlabs/eightly-backup-server/releases/download/v0.3.1/ebs-agent-darwin-amd64"
      sha256 "df5da1e1f7acac8d3969b516d47a519d26859e20587e7d0f0f20f711edd1b5c2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/imogenlabs/eightly-backup-server/releases/download/v0.3.1/ebs-agent-linux-arm64"
      sha256 "aa0f30011ca86ecae6ca883c6f8733a7c596e32f736fbcdd2190a2f70d4d2680"
    end
    on_intel do
      url "https://github.com/imogenlabs/eightly-backup-server/releases/download/v0.3.1/ebs-agent-linux-amd64"
      sha256 "075a3b17959753bb8503ab370881d20372e17f4b3c6bce27c5f854ea95f624da"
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
