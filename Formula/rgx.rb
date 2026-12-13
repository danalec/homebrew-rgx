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
  version "0.3.1"

  on_macos do
    on_arm do
      url "https://github.com/danalec/rgx/releases/download/rgx-v0.3.1/rgx-v0.3.1-aarch64-macos.tar.gz"
      sha256 "e3b7350e193f49551ad8c17668174a769323b84984f1a039bf821e93092095ba"
    end

    on_intel do
      url "https://github.com/danalec/rgx/releases/download/rgx-v0.3.1/rgx-v0.3.1-x86_64-macos.tar.gz"
      sha256 "46908e4a669972af59064d47c384051432e8c8a31e2443105c2473f4d7bb81b4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/danalec/rgx/releases/download/rgx-v0.3.1/rgx-v0.3.1-aarch64-linux.tar.gz"
      sha256 "df14a22e38862011382c555f55aafd3bc1ac16532703e99f90e0dec521931226"
    end

    on_intel do
      url "https://github.com/danalec/rgx/releases/download/rgx-v0.3.1/rgx-v0.3.1-x86_64-linux-gnu.tar.gz"
      sha256 "a6e9dd17762768b2ab49729758143980a1c7e9cb05857f14a83334f3fc5b009d"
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
