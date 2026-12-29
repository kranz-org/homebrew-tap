class Kranz < Formula
  desc "Keyboard-first local service orchestrator with a terminal UI"
  homepage "https://github.com/kranz-org/kranz"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kranz-org/kranz/releases/download/v0.23.0/kranz_0.23.0_Darwin_arm64.tar.gz"
      sha256 "68f9cd38b988dbf82a1e5402ab9ef899fa8283fe277b67dd6653d9cf81aa4ada"
    end

    on_intel do
      url "https://github.com/kranz-org/kranz/releases/download/v0.23.0/kranz_0.23.0_Darwin_x86_64.tar.gz"
      sha256 "81f986784cae1e57790944f2bbe8393dcde99c87aad18343a33d9333e0163cd4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kranz-org/kranz/releases/download/v0.23.0/kranz_0.23.0_Linux_arm64.tar.gz"
      sha256 "aa2805164a6bd3d6f99e2c82165320fec09002caab11f49ec1b3bf638f0aca81"
    end

    on_intel do
      url "https://github.com/kranz-org/kranz/releases/download/v0.23.0/kranz_0.23.0_Linux_x86_64.tar.gz"
      sha256 "d260fe2d2d3fd3a787d74ccd38a1eb51290af9d636add3bafad7dab9a97c2b9a"
    end
  end

  def install
    bin.install "kranz"
  end

  test do
    assert_match "kranz #{version}", shell_output("#{bin}/kranz --version")
  end
end
