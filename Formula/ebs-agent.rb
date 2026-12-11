class EbsAgent < Formula
  desc "Cross-platform backup agent for Eight.ly Backup Server"
  homepage "https://eight.ly"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/imogenlabs/eightly-backup-server/releases/download/v0.3.2/ebs-agent-darwin-arm64"
      sha256 "48e12f39eb478cb3651fbfb0de93bf684367946226ea32011b9b41664ceb3232"
    end
    on_intel do
      url "https://github.com/imogenlabs/eightly-backup-server/releases/download/v0.3.2/ebs-agent-darwin-amd64"
      sha256 "461c79bf477c8fb9b92c6caaff60f53c21582fff5201e562427f975e725c6c27"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/imogenlabs/eightly-backup-server/releases/download/v0.3.2/ebs-agent-linux-arm64"
      sha256 "e3af4d026de60efb9237f08cdfac2f59ab83ff20681b3fd85146da4c09cc5886"
    end
    on_intel do
      url "https://github.com/imogenlabs/eightly-backup-server/releases/download/v0.3.2/ebs-agent-linux-amd64"
      sha256 "92535e620c9372564ff314d9749ebc12dbab53a4d15158ef33c46f9ad55f89c5"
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
