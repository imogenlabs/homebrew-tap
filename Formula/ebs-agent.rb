class EbsAgent < Formula
  desc "Cross-platform backup agent for Eight.ly Backup Server"
  homepage "https://eight.ly"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/imogenlabs/eightly-backup-server/releases/download/v0.4.1/ebs-agent-darwin-arm64"
      sha256 "faa8f74e91a2127ae320f6f853eb59f0e32b2bfb42a711edb927d03f10a79f6b"
    end
    on_intel do
      url "https://github.com/imogenlabs/eightly-backup-server/releases/download/v0.4.1/ebs-agent-darwin-amd64"
      sha256 "17dfd261c470585cc7662e086e1c0e533898ecf722fc38246754d70c0e71f6dc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/imogenlabs/eightly-backup-server/releases/download/v0.4.1/ebs-agent-linux-arm64"
      sha256 "6fbd2635819aba997434a657e1674107a615d0ce2ccbfab526914dd4fddb50c7"
    end
    on_intel do
      url "https://github.com/imogenlabs/eightly-backup-server/releases/download/v0.4.1/ebs-agent-linux-amd64"
      sha256 "fa38e975add54dabb4d0527ff52912dbacf0af104817102f0be065bb49f38ec9"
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
