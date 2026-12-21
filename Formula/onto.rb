class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v0.6.0/onto-macos-arm64.tar.gz"
    sha256 "50f03a8ba48ce3ed3ecdbad8eb99b27e8e7c3275fdf47eba6ffd5695ce0c5967"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v0.6.0/onto-linux-x86_64.tar.gz"
    sha256 "ae2b98e2a6a50ba5afde24159f29e372605920346af0927c63663a59930ced8e"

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
