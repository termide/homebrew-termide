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
      sha256 "9f877a98945fb9d7faa911c808195eff455d0ac1df69443492f0f277bfd332d5"
    end

    on_arm do
      url "https://github.com/termide/termide/releases/download/0.53.0/termide-0.53.0-aarch64-apple-darwin.tar.gz"
      sha256 "6e6865561eb4fa043734148c5f8e91f1d94d8dd8799dff166d2f11cbd82282be"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/termide/termide/releases/download/0.53.0/termide-0.53.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3cb4942fa6f2a09f59e92d61cec67342d18511f6832f5996d67800ee8af0e4f8"
    end

    on_arm do
      url "https://github.com/termide/termide/releases/download/0.53.0/termide-0.53.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9816034b7d2081308f81787a165cd14463f313856bc493febceb9bb80f83ce1e"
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
