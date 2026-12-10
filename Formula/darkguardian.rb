class Darkguardian < Formula
  desc "Local HTTP/HTTPS chaos proxy with deterministic replay and shrinking"
  homepage "https://github.com/7Lavero/darkguardian"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/7Lavero/darkguardian/releases/download/v0.1.1/darkguardian_0.1.1_darwin_arm64.tar.gz"
      sha256 "48a2719feb44bf8a4bc99bb3bd622cc0e695c838f753b9b5396602645520791b"
    else
      url "https://github.com/7Lavero/darkguardian/releases/download/v0.1.1/darkguardian_0.1.1_darwin_amd64.tar.gz"
      sha256 "c212a169cc7445341b7e2950d987da600dfd02112d69648fcfe02e281de1d411"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/7Lavero/darkguardian/releases/download/v0.1.1/darkguardian_0.1.1_linux_arm64.tar.gz"
      sha256 "378477fba0313f1d34203c87b5fc368f34042f067e25cf9e34695bcdb9ed140d"
    else
      url "https://github.com/7Lavero/darkguardian/releases/download/v0.1.1/darkguardian_0.1.1_linux_amd64.tar.gz"
      sha256 "bd0524e1e8baa827332bde834f830e2f073f02f23fa0c1a82861db6a0438cad1"
    end
  end

  def install
    bin.install "dg"
  end

  test do
    assert_match "0.1.1", shell_output("#{bin}/dg version")
  end
end