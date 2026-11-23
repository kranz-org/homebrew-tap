class Kranz < Formula
  desc "Keyboard-first local service orchestrator with a terminal UI"
  homepage "https://github.com/kranz-org/kranz"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kranz-org/kranz/releases/download/v0.19.1/kranz_0.19.1_Darwin_arm64.tar.gz"
      sha256 "0efeea3de2ede1973d9e7b3c86161b11dcb3621002d795c136c7714062ad9bc9"
    end

    on_intel do
      url "https://github.com/kranz-org/kranz/releases/download/v0.19.1/kranz_0.19.1_Darwin_x86_64.tar.gz"
      sha256 "3d2ce925a457ca9a6c2730e0cb15d41c3d4359a4b84b45a51710eda93f3aad22"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kranz-org/kranz/releases/download/v0.19.1/kranz_0.19.1_Linux_arm64.tar.gz"
      sha256 "7916b5025c8710ae2febb208f4f9646cbdc8d02429d4dc324471c1a0a44b7b2f"
    end

    on_intel do
      url "https://github.com/kranz-org/kranz/releases/download/v0.19.1/kranz_0.19.1_Linux_x86_64.tar.gz"
      sha256 "8649fc3f4a47e3158276d9ddbf020434fd71687e374ed46ab8289f105c8723e1"
    end
  end

  def install
    bin.install "kranz"
  end

  test do
    assert_match "kranz #{version}", shell_output("#{bin}/kranz --version")
  end
end
