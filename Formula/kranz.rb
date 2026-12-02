class Kranz < Formula
  desc "Keyboard-first local service orchestrator with a terminal UI"
  homepage "https://github.com/kranz-org/kranz"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kranz-org/kranz/releases/download/v0.20.1/kranz_0.20.1_Darwin_arm64.tar.gz"
      sha256 "7d757bb89395b768b1ef5508321c268e7bd60bfa77cee8852a9139af2f145219"
    end

    on_intel do
      url "https://github.com/kranz-org/kranz/releases/download/v0.20.1/kranz_0.20.1_Darwin_x86_64.tar.gz"
      sha256 "7ca604a65e00235dc34c3c12bd1a83cef91a30f26b0ce929c3fc36bbb779f8ee"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kranz-org/kranz/releases/download/v0.20.1/kranz_0.20.1_Linux_arm64.tar.gz"
      sha256 "abd6c684604fd0682010f97451ac43e7407a8d8b1d8b7e8e6d2c714d01e810e7"
    end

    on_intel do
      url "https://github.com/kranz-org/kranz/releases/download/v0.20.1/kranz_0.20.1_Linux_x86_64.tar.gz"
      sha256 "af2f554a456d41d328a2c0ff437b68074ad86efcc8814955c7be746b42270dd0"
    end
  end

  def install
    bin.install "kranz"
  end

  test do
    assert_match "kranz #{version}", shell_output("#{bin}/kranz --version")
  end
end
