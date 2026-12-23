class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v0.28.0/onto-macos-arm64.tar.gz"
    sha256 "ca2fdf569f51b83c1cbaa84179db274305b3308c327e296ea447cdec43aadd83"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v0.28.0/onto-linux-x86_64.tar.gz"
    sha256 "db439e245fd9d1a0b11383f067130a8151f34eec58eda0de5661f9d374a89e9f"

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
