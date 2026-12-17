class Termide < Formula
  desc "Cross-platform terminal IDE, file manager and virtual terminal"
  homepage "https://github.com/termide/termide"
  version "0.52.2"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_intel do
      url "https://github.com/termide/termide/releases/download/0.52.2/termide-0.52.2-x86_64-apple-darwin.tar.gz"
      sha256 "8f5954601a12ebe222085740a181304b38d8766450ed05a07cb2b081db33b46b"
    end

    on_arm do
      url "https://github.com/termide/termide/releases/download/0.52.2/termide-0.52.2-aarch64-apple-darwin.tar.gz"
      sha256 "5b31b16879e76a636bdd1951e6c7103c842c427e819c6a6f3014028e1cbc9477"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/termide/termide/releases/download/0.52.2/termide-0.52.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9aff72b26820f7a35b585f777a880167878697363cba26a29850ae2732935598"
    end

    on_arm do
      url "https://github.com/termide/termide/releases/download/0.52.2/termide-0.52.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f74ae70f681dde9854d034d84d2084cd2918c67f1b6ad8a7251e1b8048c76d75"
    end
  end

  def install
    bin.install "termide"
    doc.install "README.md"
    doc.install "LICENSE"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/termide --version")
  end
end
