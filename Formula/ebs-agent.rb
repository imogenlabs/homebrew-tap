class EbsAgent < Formula
  desc "Cross-platform backup agent for Eight.ly Backup Server"
  homepage "https://eight.ly"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/imogenlabs/eightly-backup-server/releases/download/v0.4.0/ebs-agent-darwin-arm64"
      sha256 "b01be134032ebd51228abc8ca55390097db13435b77b1d82a7834bd14a0bfc44"
    end
    on_intel do
      url "https://github.com/imogenlabs/eightly-backup-server/releases/download/v0.4.0/ebs-agent-darwin-amd64"
      sha256 "8cb3dc32314c07de846ef29bf7bb856542ef4477efa189a8bb0edf491e620d94"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/imogenlabs/eightly-backup-server/releases/download/v0.4.0/ebs-agent-linux-arm64"
      sha256 "cf32c84d1c3f1f3815caf39e7eac8f0021134e6949c0a155bb26d9eef9f91df0"
    end
    on_intel do
      url "https://github.com/imogenlabs/eightly-backup-server/releases/download/v0.4.0/ebs-agent-linux-amd64"
      sha256 "83d4aa83ff4818909f33458544abade38e4897ab158dcfb4414e4f886013474d"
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
