class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v1.17.0/onto-macos-arm64.tar.gz"
    sha256 "119fbbca2a195abfd6567cb9d9481c5966f641783cd0f651834608ec6758e54a"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v1.17.0/onto-linux-x86_64.tar.gz"
    sha256 "36ba9a97f8214d8c13b48f88edce192f7790d9e06257d21ce60504a035473a28"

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
