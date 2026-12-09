class Termide < Formula
  desc "Cross-platform terminal IDE, file manager and virtual terminal"
  homepage "https://github.com/termide/termide"
  version "0.52.0"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_intel do
      url "https://github.com/termide/termide/releases/download/0.52.0/termide-0.52.0-x86_64-apple-darwin.tar.gz"
      sha256 "d06d95eae9df7f1bf578bbb1f029d531f5e2d9a0ea8f2e5ff27a9bfdb0239986"
    end

    on_arm do
      url "https://github.com/termide/termide/releases/download/0.52.0/termide-0.52.0-aarch64-apple-darwin.tar.gz"
      sha256 "afe3cd0eaaea8fc9cb3f7799fb0c7a56b9fc9a067913653e7f07f80d691533e5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/termide/termide/releases/download/0.52.0/termide-0.52.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a1745f1044e405947b755213e77269f16bae09b64d91b96f8d968f4c12cace9a"
    end

    on_arm do
      url "https://github.com/termide/termide/releases/download/0.52.0/termide-0.52.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dfc8f689fe53d4f05dbcf28bc25fc3c72430868a44ca41a34abb124d38315f79"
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
