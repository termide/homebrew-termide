class Termide < Formula
  desc "Cross-platform terminal IDE, file manager and virtual terminal"
  homepage "https://github.com/termide/termide"
  version "0.53.0"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_intel do
      url "https://github.com/termide/termide/releases/download/0.53.0/termide-0.53.0-x86_64-apple-darwin.tar.gz"
      sha256 "f03e3a9867ef2ff84b359d3067db1bd9b1402e17970608bc3bf2f6003777919a"
    end

    on_arm do
      url "https://github.com/termide/termide/releases/download/0.53.0/termide-0.53.0-aarch64-apple-darwin.tar.gz"
      sha256 "6c072696fa5e1889a1c6fbe6995dfeb7aa0e273bad9ccd5856af94c24baba40f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/termide/termide/releases/download/0.53.0/termide-0.53.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4af22999cb2e3b20072c799de604e1f5cef9a893af267a5926e61f51cb503a9f"
    end

    on_arm do
      url "https://github.com/termide/termide/releases/download/0.53.0/termide-0.53.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9a3bef2c87de9b625de3e92609c5677fc433a21936b9580d447682ed404ef1e0"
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
