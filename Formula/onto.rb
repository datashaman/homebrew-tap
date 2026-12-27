class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v1.42.0/onto-macos-arm64.tar.gz"
    sha256 "5a597e7d2d6e38b37b4abd2f518ec3fffcc2d85b66e8f6c731c0b3c795fd133b"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v1.42.0/onto-linux-x86_64.tar.gz"
    sha256 "9053cb1947c01e9cbac33686a299dfbb95842ac97fc2b38de09fb1535328b318"

    depends_on arch: :x86_64
  end

  def install
    bin.install "onto"
  end

  test do
    output = shell_output("#{bin}/onto demo")
    assert_match "Hidden by policy", output
    assert_match "1 edit, 120000 → 125000", output
  end
end
