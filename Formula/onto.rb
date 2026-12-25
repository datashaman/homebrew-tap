class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v1.24.0/onto-macos-arm64.tar.gz"
    sha256 "dfe4cfbd7bbb38875ea39c45c672516971fab0c51df8455ff51a1f93c2a53889"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v1.24.0/onto-linux-x86_64.tar.gz"
    sha256 "d2180b07f5ceef225f401d010df76223536d5f0b122c7b80b3c27b6d54961490"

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
