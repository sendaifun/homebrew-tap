class Safedev < Formula
  desc "Run repos and Codex inside isolated per-project dev boxes"
  homepage "https://github.com/sendaifun/devbox"
  url "https://github.com/sendaifun/devbox/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "d0b940744c8413116fb9db539e7139663e371f26030dcb072c05049fe6f6c35b"
  license "MIT"

  depends_on "rust" => :build
  depends_on "lima"

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "SafeDev", shell_output("#{bin}/safedev --help")
  end
end
