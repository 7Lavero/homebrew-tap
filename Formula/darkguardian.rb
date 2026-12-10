class Darkguardian < Formula
  desc "Local HTTP/HTTPS chaos proxy with deterministic replay and shrinking"
  homepage "https://github.com/7Lavero/darkguardian"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/7Lavero/darkguardian/releases/download/v0.1.0/darkguardian_0.1.0_darwin_arm64.tar.gz"
      sha256 "5ca9f4e9ccae1562fdb8c33b08bbffd831eea5886ef4631616d9e27b9b6cd117"
    else
      url "https://github.com/7Lavero/darkguardian/releases/download/v0.1.0/darkguardian_0.1.0_darwin_amd64.tar.gz"
      sha256 "c3914514397fcb8d7b35e4a00e51abd3fb2e0bfc764b1106390c9f096274d687"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/7Lavero/darkguardian/releases/download/v0.1.0/darkguardian_0.1.0_linux_arm64.tar.gz"
      sha256 "3d0fd8340a5934a1eb0b7d15a96a7c85230b86adf59b8beb5f93e16341138618"
    else
      url "https://github.com/7Lavero/darkguardian/releases/download/v0.1.0/darkguardian_0.1.0_linux_amd64.tar.gz"
      sha256 "e7b5fa5497ad1a296f69682838de78f4cf1ff187f8df5c23493486c1861be4fd"
    end
  end

  def install
    bin.install "dg"
  end

  test do
    assert_match "0.1.0", shell_output("#{bin}/dg version")
  end
end