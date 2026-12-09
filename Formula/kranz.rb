class Kranz < Formula
  desc "Keyboard-first local service orchestrator with a terminal UI"
  homepage "https://github.com/kranz-org/kranz"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kranz-org/kranz/releases/download/v0.21.1/kranz_0.21.1_Darwin_arm64.tar.gz"
      sha256 "c324336c0b4101995ce199d137f23ba73d0901f05f5980b17eb8e195798a73a9"
    end

    on_intel do
      url "https://github.com/kranz-org/kranz/releases/download/v0.21.1/kranz_0.21.1_Darwin_x86_64.tar.gz"
      sha256 "20c5916e5a4505c3537c005ada0d1bab11adcfea7a6cbcf621dd7c045bcc75ce"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kranz-org/kranz/releases/download/v0.21.1/kranz_0.21.1_Linux_arm64.tar.gz"
      sha256 "86442916693fd89d2393f6adcdbd5cf61abf5cde2dab86ea8df3afec26a8b177"
    end

    on_intel do
      url "https://github.com/kranz-org/kranz/releases/download/v0.21.1/kranz_0.21.1_Linux_x86_64.tar.gz"
      sha256 "c40a6ffd9290eff4424817eb05ccb17304e376fb52c9373b5768f1b9338f0104"
    end
  end

  def install
    bin.install "kranz"
  end

  test do
    assert_match "kranz #{version}", shell_output("#{bin}/kranz --version")
  end
end
