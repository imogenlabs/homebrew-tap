class Keen < Formula
  desc "Atlassian CLI and MCP server: Jira, Confluence, Bitbucket, Admin and more"
  homepage "https://github.com/imogenlabs/keen"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/imogenlabs/keen/releases/download/v1.9.2/keen_darwin_arm64.tar.gz"
      sha256 "789d6f913af414d8ff8066c92740fa41978db9e31257bb7733af7a99072cf7eb"
    end
    on_intel do
      url "https://github.com/imogenlabs/keen/releases/download/v1.9.2/keen_darwin_amd64.tar.gz"
      sha256 "226e1bfeb99954d5c7b3ac1eed2a716b38f64e08d05ee968d90111db161959a8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/imogenlabs/keen/releases/download/v1.9.2/keen_linux_arm64.tar.gz"
      sha256 "aa5ba46df3a54b56e01761c2c519e18714c7ce9bd3db40ab29ba4a3d4296d57c"
    end
    on_intel do
      url "https://github.com/imogenlabs/keen/releases/download/v1.9.2/keen_linux_amd64.tar.gz"
      sha256 "4bd7393c49b6cf7631dff40e7c04801b3a6ff4d89cbd95c810028ef25053b611"
    end
  end

  def install
    bin.install "keen", "keen-mcp"
  end

  test do
    assert_match "keen #{version}", shell_output("#{bin}/keen version")
    assert_predicate bin/"keen-mcp", :executable?
  end
end
