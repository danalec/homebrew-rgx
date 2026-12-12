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
  version "0.3.0"

  on_macos do
    on_arm do
      url "https://github.com/danalec/rgx/releases/download/rgx-v0.3.0/rgx-v0.3.0-aarch64-macos.tar.gz"
      sha256 "9b0e468e65e320185497fa74a7943cb59aa8a10606ccb07a004293fd387ab6d2"
    end

    on_intel do
      url "https://github.com/danalec/rgx/releases/download/rgx-v0.3.0/rgx-v0.3.0-x86_64-macos.tar.gz"
      sha256 "1edfb0a77abbc515ea5761b0809012eedb4d3a8df86f96cd6a57982e732d42b0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/danalec/rgx/releases/download/rgx-v0.3.0/rgx-v0.3.0-aarch64-linux.tar.gz"
      sha256 "3951bc64866e1997fb661b2d1449a65fda7ade4743ef8c14617146a96f684369"
    end

    on_intel do
      url "https://github.com/danalec/rgx/releases/download/rgx-v0.3.0/rgx-v0.3.0-x86_64-linux-gnu.tar.gz"
      sha256 "359d282498123013b081cc4eecdab0d01c7c52f870b12e0e1b73b703cb777def"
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
