class Termide < Formula
  desc "Cross-platform terminal IDE, file manager and virtual terminal"
  homepage "https://github.com/termide/termide"
  version "0.52.1"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_intel do
      url "https://github.com/termide/termide/releases/download/0.52.1/termide-0.52.1-x86_64-apple-darwin.tar.gz"
      sha256 "1cc806cec85dcacbd808ba575dea393ff0a71a713ddfdb2d59983c1441d29233"
    end

    on_arm do
      url "https://github.com/termide/termide/releases/download/0.52.1/termide-0.52.1-aarch64-apple-darwin.tar.gz"
      sha256 "abb801c75e7bdcfbff3f724d93dfbe50a328613aca76c273da7a730e6d2ecefd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/termide/termide/releases/download/0.52.1/termide-0.52.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7308fb43f9cdef2981e246619ab1c803a84dafd2f0c0e1cdd43bef9ed351bf99"
    end

    on_arm do
      url "https://github.com/termide/termide/releases/download/0.52.1/termide-0.52.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "579443bba5370270c382a13d30726ed2d02658b3c8cf44c63da774f32f032fdb"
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
