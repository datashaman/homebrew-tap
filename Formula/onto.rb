class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v1.41.0/onto-macos-arm64.tar.gz"
    sha256 "663e3348376f54e47c8e68259a4598b33232e0680d3085d863b8066575c5d634"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v1.41.0/onto-linux-x86_64.tar.gz"
    sha256 "6fcca07b45aec4b2f3b85ef9439d52e1e7514d19c170ace7d62cbabdd2f225c7"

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
