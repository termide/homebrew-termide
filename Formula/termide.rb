class Termide < Formula
  desc "Cross-platform terminal IDE, file manager and virtual terminal"
  homepage "https://github.com/termide/termide"
  version "0.51.0"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_intel do
      url "https://github.com/termide/termide/releases/download/0.51.0/termide-0.51.0-x86_64-apple-darwin.tar.gz"
      sha256 "cbafd8d7556db3f12efb69fe963de11a69a69fd8ef74628c4034d0e84c5064a4"
    end

    on_arm do
      url "https://github.com/termide/termide/releases/download/0.51.0/termide-0.51.0-aarch64-apple-darwin.tar.gz"
      sha256 "3af1ba186f4822bc872dad186b028f2da3be108e6151d138d6076947ac835b70"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/termide/termide/releases/download/0.51.0/termide-0.51.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9635711cb9526e0d0143390d59f417952bae62c9163a4871a23a1a875db3878c"
    end

    on_arm do
      url "https://github.com/termide/termide/releases/download/0.51.0/termide-0.51.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "071574b467d40bda4fdb0a323f2122c64ad3a9f0fc81b44efd45f4f5e9e7ca92"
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
