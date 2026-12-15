class Keen < Formula
  desc "Atlassian CLI and MCP server: Jira, Confluence, Bitbucket, Admin and more"
  homepage "https://github.com/imogenlabs/keen"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/imogenlabs/keen/releases/download/v1.9.1/keen_darwin_arm64.tar.gz"
      sha256 "71777a491f733ba44cb00fdb5b3b485fe395cac1aa4e565b14f88a0cc24cab9d"
    end
    on_intel do
      url "https://github.com/imogenlabs/keen/releases/download/v1.9.1/keen_darwin_amd64.tar.gz"
      sha256 "42a7e49796f7bfbef557c93cc9dae66aee7fbcae6803bc33542b16590e6c6490"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/imogenlabs/keen/releases/download/v1.9.1/keen_linux_arm64.tar.gz"
      sha256 "14239303e00a9c3c39208b48562306dd08f18ea49669ad6d6847ac4344a7d171"
    end
    on_intel do
      url "https://github.com/imogenlabs/keen/releases/download/v1.9.1/keen_linux_amd64.tar.gz"
      sha256 "bafacbf2e85e1a94d8b35577491f864c617d4bb8e3be827a8e7ca24588a57eb4"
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
