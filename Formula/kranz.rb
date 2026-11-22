class Kranz < Formula
  desc "Keyboard-first local service orchestrator with a terminal UI"
  homepage "https://github.com/kranz-org/kranz"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kranz-org/kranz/releases/download/v0.19.0/kranz_0.19.0_Darwin_arm64.tar.gz"
      sha256 "24ab338f0885d541ef7e11edf8d0f6c6c33ae447edb9676affd9cd12f15ec9fc"
    end

    on_intel do
      url "https://github.com/kranz-org/kranz/releases/download/v0.19.0/kranz_0.19.0_Darwin_x86_64.tar.gz"
      sha256 "b85f1a53ee1893d17059dc47573b3e2e5d330a485d8bfc565ebd8f83df59f1cf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kranz-org/kranz/releases/download/v0.19.0/kranz_0.19.0_Linux_arm64.tar.gz"
      sha256 "73d0cb086f7381ad1d7862b37abe7560a117c018266bd7f2d70789f5686121b6"
    end

    on_intel do
      url "https://github.com/kranz-org/kranz/releases/download/v0.19.0/kranz_0.19.0_Linux_x86_64.tar.gz"
      sha256 "73485142fa8b9b237e8bf2945b2cb536367122db72a4e8c621bb9ff64307c175"
    end
  end

  def install
    bin.install "kranz"
  end

  test do
    assert_match "kranz #{version}", shell_output("#{bin}/kranz --version")
  end
end
