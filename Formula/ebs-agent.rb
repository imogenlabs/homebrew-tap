class EbsAgent < Formula
  desc "Cross-platform backup agent for Eight.ly Backup Server"
  homepage "https://eight.ly"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/imogenlabs/eightly-backup-server/releases/download/v0.5.0/ebs-agent-darwin-arm64"
      sha256 "639b50360ce39421ffc742acb6627626397536606838297d4e5c77eb7730b54a"
    end
    on_intel do
      url "https://github.com/imogenlabs/eightly-backup-server/releases/download/v0.5.0/ebs-agent-darwin-amd64"
      sha256 "5e02a6faf2836a091263f7515f2ab882e07b4195b6bf683794f009202e3fcd44"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/imogenlabs/eightly-backup-server/releases/download/v0.5.0/ebs-agent-linux-arm64"
      sha256 "cd25ec641da7abb935193f5b0afd5f5f7267fbe6636b0f9bb487c7fdddf7e136"
    end
    on_intel do
      url "https://github.com/imogenlabs/eightly-backup-server/releases/download/v0.5.0/ebs-agent-linux-amd64"
      sha256 "fa4143cddca326d1c2981f811e4286e136f210eb8ba69bd66201392aa913c4bf"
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
