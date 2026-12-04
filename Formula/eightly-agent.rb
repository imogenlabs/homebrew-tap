class EightlyAgent < Formula
  desc "Lightweight Docker management agent for Eight.ly OS"
  homepage "https://eight.ly"
  version "2.1.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/imogenlabs/eightly-agent/releases/download/v2.1.2/eightly-agent-darwin-arm64"
      sha256 "199b3ecc9d4787e3c31cb2e39731c0a0aef31be1fe31cc823d700b75dc2ff1c3"
    end
    on_intel do
      url "https://github.com/imogenlabs/eightly-agent/releases/download/v2.1.2/eightly-agent-darwin-amd64"
      sha256 "14a1b401122380c7f415643b1469fa985f4dd52516cd1d98d130cc0962a81d9d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/imogenlabs/eightly-agent/releases/download/v2.1.2/eightly-agent-linux-arm64"
      sha256 "cd25382f41d1307c2d69e6853515a6efb41e54cb81ad73282bce9f9291e8693c"
    end
    on_intel do
      url "https://github.com/imogenlabs/eightly-agent/releases/download/v2.1.2/eightly-agent-linux-amd64"
      sha256 "0627fd830030328068c605c2bf176e91e2a730d6507ccf6e6ff0166f8e1bdef2"
    end
  end

  def install
    binary_name = "eightly-agent"
    # The downloaded file is already the binary
    bin.install Dir["eightly-agent-*"].first => binary_name
  end

  service do
    run [opt_bin/"eightly-agent"]
    keep_alive true
    log_path var/"log/eightly-agent.log"
    error_log_path var/"log/eightly-agent.log"
  end

  test do
    assert_match "eightly-agent", shell_output("#{bin}/eightly-agent --version 2>&1", 0)
  end
end
