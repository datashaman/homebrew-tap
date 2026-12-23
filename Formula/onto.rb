class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v1.0.0/onto-macos-arm64.tar.gz"
    sha256 "aaf42587a0d85eb94acdee3eafed1d086099e677af40380bc0c44ce39a1048af"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v1.0.0/onto-linux-x86_64.tar.gz"
    sha256 "e51e4844fe421a97a6cf5bb5dc0bbd41e341749a2ade334cb917bcb0fe513530"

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
