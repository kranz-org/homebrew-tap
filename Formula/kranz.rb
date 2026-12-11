class Kranz < Formula
  desc "Keyboard-first local service orchestrator with a terminal UI"
  homepage "https://github.com/kranz-org/kranz"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kranz-org/kranz/releases/download/v0.22.0/kranz_0.22.0_Darwin_arm64.tar.gz"
      sha256 "d2a2aad16716660e371f4bd54373849387db713bd1c50572d329a181a73fda80"
    end

    on_intel do
      url "https://github.com/kranz-org/kranz/releases/download/v0.22.0/kranz_0.22.0_Darwin_x86_64.tar.gz"
      sha256 "f07aa950e7ffad3d3e036b48f37e47fb5876262500ddf6dffb11a3b3624414a6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kranz-org/kranz/releases/download/v0.22.0/kranz_0.22.0_Linux_arm64.tar.gz"
      sha256 "9f6fc0cb10b159eeeb00129059c2b6d94f6ecf17ed0992ac4e57f9333c3d82a4"
    end

    on_intel do
      url "https://github.com/kranz-org/kranz/releases/download/v0.22.0/kranz_0.22.0_Linux_x86_64.tar.gz"
      sha256 "8a90a04da9967d2b6a317be0f62d567e6e1be74dd74592fc410613701442acae"
    end
  end

  def install
    bin.install "kranz"
  end

  test do
    assert_match "kranz #{version}", shell_output("#{bin}/kranz --version")
  end
end
