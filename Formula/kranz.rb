class Kranz < Formula
  desc "Keyboard-first local service orchestrator with a terminal UI"
  homepage "https://github.com/kranz-org/kranz"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kranz-org/kranz/releases/download/v0.20.0/kranz_0.20.0_Darwin_arm64.tar.gz"
      sha256 "230c256198337e19f1f770d3012da4f52ea98d773ee220e96bfc93574515f7cd"
    end

    on_intel do
      url "https://github.com/kranz-org/kranz/releases/download/v0.20.0/kranz_0.20.0_Darwin_x86_64.tar.gz"
      sha256 "68db4bcff22ca53a1b3ce34d5df8f2d68257a4837468670076cfbf9c3d4228cd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kranz-org/kranz/releases/download/v0.20.0/kranz_0.20.0_Linux_arm64.tar.gz"
      sha256 "5c6b6c2f672f8d028f2756cd842fc2840b4a0f87df5a149fe88e223c6fa3a1c8"
    end

    on_intel do
      url "https://github.com/kranz-org/kranz/releases/download/v0.20.0/kranz_0.20.0_Linux_x86_64.tar.gz"
      sha256 "38a2a91b33b6df5db77b0bbfbc50f02b224da03ad04957d4833bec6c634579e9"
    end
  end

  def install
    bin.install "kranz"
  end

  test do
    assert_match "kranz #{version}", shell_output("#{bin}/kranz --version")
  end
end
