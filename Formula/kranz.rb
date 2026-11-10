class Kranz < Formula
  desc "Keyboard-first local service orchestrator with a terminal UI"
  homepage "https://github.com/kranz-org/kranz"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kranz-org/kranz/releases/download/v0.18.1/kranz_0.18.1_Darwin_arm64.tar.gz"
      sha256 "fe97ff5930ec49bdc734b4fc18aa6dbbfb850effc42927983c1b38f7eab0773f"
    end

    on_intel do
      url "https://github.com/kranz-org/kranz/releases/download/v0.18.1/kranz_0.18.1_Darwin_x86_64.tar.gz"
      sha256 "e95b1aaa7980960fcae9c976f9513dffe25cba932af3eacd20609af0041692c3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kranz-org/kranz/releases/download/v0.18.1/kranz_0.18.1_Linux_arm64.tar.gz"
      sha256 "c71bb8dca64edd37582d28eacab85fb9d1d3da8c145366f1efbfd1ab47adb585"
    end

    on_intel do
      url "https://github.com/kranz-org/kranz/releases/download/v0.18.1/kranz_0.18.1_Linux_x86_64.tar.gz"
      sha256 "32e55d7e869dbc8090644cde0e039d94caf5f91718e33e938827ce7311b64701"
    end
  end

  def install
    bin.install "kranz"
  end

  test do
    assert_match "kranz #{version}", shell_output("#{bin}/kranz --version")
  end
end
