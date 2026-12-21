class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v0.10.0/onto-macos-arm64.tar.gz"
    sha256 "b6d2928512551293196a69aec82a1e6cbe60e850338d285fd47c65d5dd301d5c"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v0.10.0/onto-linux-x86_64.tar.gz"
    sha256 "d2efef5c255aea146611ccc2a17b74ef7d080da573d26fc69699c7cce41517cc"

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
