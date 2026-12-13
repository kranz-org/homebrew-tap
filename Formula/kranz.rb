class Kranz < Formula
  desc "Keyboard-first local service orchestrator with a terminal UI"
  homepage "https://github.com/kranz-org/kranz"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kranz-org/kranz/releases/download/v0.22.1/kranz_0.22.1_Darwin_arm64.tar.gz"
      sha256 "8c5c9255b439f3ab51bc46d589ece644e80c1048db7a942d4da263deed87a090"
    end

    on_intel do
      url "https://github.com/kranz-org/kranz/releases/download/v0.22.1/kranz_0.22.1_Darwin_x86_64.tar.gz"
      sha256 "e0876c244449d7f6b42d4bd572c712f61d82021b4448e855fab25d61d4de60e8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kranz-org/kranz/releases/download/v0.22.1/kranz_0.22.1_Linux_arm64.tar.gz"
      sha256 "74fe035704fbb3af26c33b9b641b9e097156ce6834d13a2ef0439c33622fe8e0"
    end

    on_intel do
      url "https://github.com/kranz-org/kranz/releases/download/v0.22.1/kranz_0.22.1_Linux_x86_64.tar.gz"
      sha256 "817ad533260498f2cf502520ea9ee1e7b1270c2e18dd4a67cd01d23690cfb330"
    end
  end

  def install
    bin.install "kranz"
  end

  test do
    assert_match "kranz #{version}", shell_output("#{bin}/kranz --version")
  end
end
