class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v0.16.0/onto-macos-arm64.tar.gz"
    sha256 "b61a0fc593dc7637da149962b55631299cdf942af09e2fa69bdb1a94d9ea264e"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v0.16.0/onto-linux-x86_64.tar.gz"
    sha256 "1fc79d72267cc14ef7fc64d6b962e879e3350b2f464ea038f4a1c8c4f7324d92"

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
