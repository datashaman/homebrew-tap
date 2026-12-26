class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v1.36.0/onto-macos-arm64.tar.gz"
    sha256 "601666e17bbca0bce14e587ffde389dc97d115ed2aac4c710c7915ba5d856ac0"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v1.36.0/onto-linux-x86_64.tar.gz"
    sha256 "ea621e4dad324cebae08172cec1e26fbf9933cc37ea20ac9e55557f52db77055"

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
