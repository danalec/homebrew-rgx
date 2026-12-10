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
  version "0.1.16"

  on_macos do
    on_arm do
      url "https://github.com/danalec/rgx/releases/download/rgx-v0.1.16/rgx-v0.1.16-aarch64-macos.tar.gz"
      sha256 "0eab95628576a476b4d3b7634918808e7f5baa9840378547dec832c4974a94c8"
    end

    on_intel do
      url "https://github.com/danalec/rgx/releases/download/rgx-v0.1.16/rgx-v0.1.16-x86_64-macos.tar.gz"
      sha256 "14a0f25477191fb60511e79b30934d16e32d7b32f015b9d2b556925e944d4359"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/danalec/rgx/releases/download/rgx-v0.1.16/rgx-v0.1.16-aarch64-linux.tar.gz"
      sha256 "741b667331a836386f825813f639a18cfd32b94ed0eb050af852b7ee82107d7a"
    end

    on_intel do
      url "https://github.com/danalec/rgx/releases/download/rgx-v0.1.16/rgx-v0.1.16-x86_64-linux-gnu.tar.gz"
      sha256 "45380e9c98af35e55848c77c2777520f884ffb0217c166ebcee34e57099ab407"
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
