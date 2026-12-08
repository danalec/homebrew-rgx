# SPDX-License-Identifier: Apache-2.0
#
# The Homebrew formula for rgx.
#
# The package is called rgx because that name is free in homebrew-core: the
# one that was taken was the crates.io one, which ships as rgx-search and
# installs the same binary.
#
# The URLs name the macOS and Linux archives Homebrew downloads, and the
# digest under a URL is the digest of the file that URL fetches. All of them
# are release data: scripts/push-github.sh rewrites the URLs, the digests and
# the version when it publishes those archives, and a rewrite that does not
# move is a refusal and not a warning.
class Rgx < Formula
  desc "Search inside everything: PDFs, Office documents, archives, 3D models, checkpoints, databases, e-mail"
  homepage "https://github.com/danalec/rgx"
  license "Apache-2.0"
  version "0.1.15"

  on_macos do
    on_arm do
      url "https://github.com/danalec/rgx/releases/download/rgx-v0.1.15/rgx-v0.1.15-aarch64-macos.tar.gz"
      sha256 "89c1626ce2fa90f4fdd4fd1fe9a4a300f7fd27f9dd0fb964e45e4b57280a4c07"
    end

    on_intel do
      url "https://github.com/danalec/rgx/releases/download/rgx-v0.1.15/rgx-v0.1.15-x86_64-macos.tar.gz"
      sha256 "894014ca842cac59490d451f902f010d08dbe194bca95795f8c2b42fcfda3b81"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/danalec/rgx/releases/download/rgx-v0.1.15/rgx-v0.1.15-aarch64-linux.tar.gz"
      sha256 "bd06c551c3d7d0b253b2d2999f4c8c0ffa4edea7ceae990deef59c933b34c0c9"
    end

    on_intel do
      url "https://github.com/danalec/rgx/releases/download/rgx-v0.1.15/rgx-v0.1.15-x86_64-linux-gnu.tar.gz"
      sha256 "ca8eec58c8094e7d0724bbbb0dc62c1235f9e2883cd9ef054cca94ea2f92ce10"
    end
  end

  def install
    # The archive holds one directory named after the release, and the
    # binary inside it keeps the name it has everywhere else. The formula
    # does not depend on whether the extraction keeps that directory: the
    # binary is found wherever it is, and a file that is not there is a
    # failure said out loud rather than a formula that installs nothing.
    binary = Dir["rgx-v*/rgx"].first || Dir["rgx"].first
    raise "no rgx binary in the archive" if binary.nil?

    bin.install binary => "rgx"
  end

  test do
    (testpath / "invoice.txt").write("invoice\n")
    out = shell_output("#{bin}/rgx --count --no-filename invoice #{testpath}")
    assert_equal "1", out.strip
  end
end
