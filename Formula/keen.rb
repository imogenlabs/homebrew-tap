class Keen < Formula
  desc "Atlassian CLI and MCP server: Jira, Confluence, Bitbucket, Admin and more"
  homepage "https://github.com/imogenlabs/keen"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/imogenlabs/keen/releases/download/v1.9.3/keen_darwin_arm64.tar.gz"
      sha256 "240ebea269a9d1d74027660a52c8fb50b7f593f83dd1bd24990474af7a76d737"
    end
    on_intel do
      url "https://github.com/imogenlabs/keen/releases/download/v1.9.3/keen_darwin_amd64.tar.gz"
      sha256 "9c2bb36be4214672148317778fcd8aa605810f06d5ab4e28e76e49e13f3acf27"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/imogenlabs/keen/releases/download/v1.9.3/keen_linux_arm64.tar.gz"
      sha256 "44e761791d68bf05166cf9ff29d03ee999db1bf2c5b909eb9a26fa76376f3cea"
    end
    on_intel do
      url "https://github.com/imogenlabs/keen/releases/download/v1.9.3/keen_linux_amd64.tar.gz"
      sha256 "6e8a702cbeb786f5fb1086630714075757806a4067990c1be2cd54bf032b5228"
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
