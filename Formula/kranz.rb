class Kranz < Formula
  desc "Keyboard-first local service orchestrator with a terminal UI"
  homepage "https://github.com/kranz-org/kranz"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kranz-org/kranz/releases/download/v0.21.0/kranz_0.21.0_Darwin_arm64.tar.gz"
      sha256 "2d9e80a5ed3687a7e9abd4e7d564b23a2d8e832709a97a3ab65e3573c01f2a49"
    end

    on_intel do
      url "https://github.com/kranz-org/kranz/releases/download/v0.21.0/kranz_0.21.0_Darwin_x86_64.tar.gz"
      sha256 "828b11e2fa265ad740c05dcb315824740d358918a88c4614f505ecc826d87093"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kranz-org/kranz/releases/download/v0.21.0/kranz_0.21.0_Linux_arm64.tar.gz"
      sha256 "b7dd6ebf1613b820a8f6bf6d9be0db0dd8aa2eba904cfb24a08e993fc7d431a7"
    end

    on_intel do
      url "https://github.com/kranz-org/kranz/releases/download/v0.21.0/kranz_0.21.0_Linux_x86_64.tar.gz"
      sha256 "f9ef97533108c58813d1ff54aeb57eaaa66189ca39be4184a2c67077afa7564f"
    end
  end

  def install
    bin.install "kranz"
  end

  test do
    assert_match "kranz #{version}", shell_output("#{bin}/kranz --version")
  end
end
