#!/usr/bin/env python3
"""Write Formula/ebs-agent.rb for the Eight.ly Backup Server's latest release.

The backup server's release publishes bare agent binaries with no checksum
file, so each one is downloaded and hashed here. While that repository is
private its releases cannot be read without a token, and no one could install
them anyway: the script then says so, changes nothing, and exits 0.

    .github/scripts/update-ebs-agent.py            # latest release
    .github/scripts/update-ebs-agent.py v0.1.15    # a given tag
"""
import hashlib
import pathlib
import sys
import urllib.error
import urllib.request

REPO = "imogenlabs/eightly-backup-server"
FORMULA = pathlib.Path(__file__).resolve().parents[2] / "Formula" / "ebs-agent.rb"
UA = {"User-Agent": "homebrew-tap"}


def latest_tag():
    # github.com/<repo>/releases/latest redirects to .../releases/tag/<tag>. Unlike
    # the API, it is not rate limited for shared runners.
    req = urllib.request.Request(f"https://github.com/{REPO}/releases/latest", method="HEAD", headers=UA)
    with urllib.request.urlopen(req, timeout=60) as r:
        return r.url.rsplit("/tag/", 1)[1]


def sha256(url):
    h = hashlib.sha256()
    with urllib.request.urlopen(urllib.request.Request(url, headers=UA), timeout=300) as r:
        for block in iter(lambda: r.read(1 << 20), b""):
            h.update(block)
    return h.hexdigest()


def main():
    try:
        tag = sys.argv[1] if len(sys.argv) > 1 else latest_tag()
    except urllib.error.HTTPError as e:
        if e.code == 404:
            print(f"{REPO} releases are not public yet; Formula/ebs-agent.rb left as it is", file=sys.stderr)
            return
        raise
    base = f"https://github.com/{REPO}/releases/download/{tag}"

    def block(os_name, arch):
        url = f"{base}/ebs-agent-{os_name}-{arch}"
        return f'      url "{url}"\n      sha256 "{sha256(url)}"\n'

    def platform(dsl, os_name):
        return (f"  {dsl} do\n"
                f"    on_arm do\n{block(os_name, 'arm64')}    end\n"
                f"    on_intel do\n{block(os_name, 'amd64')}    end\n"
                f"  end\n\n")

    FORMULA.write_text(f'''class EbsAgent < Formula
  desc "Cross-platform backup agent for Eight.ly Backup Server"
  homepage "https://eight.ly"
  version "{tag.lstrip("v")}"
  license "AGPL-3.0-or-later"

{platform("on_macos", "darwin")}{platform("on_linux", "linux")}  def install
    # The downloaded asset is the bare binary; install it as `ebs-agent`.
    bin.install Dir["ebs-agent-*"].first => "ebs-agent"
  end

  test do
    # Running with no subcommand prints usage and exits 2.
    assert_match "usage", shell_output("#{{bin}}/ebs-agent 2>&1", 2)
  end
end
''')
    print(tag)


if __name__ == "__main__":
    main()
