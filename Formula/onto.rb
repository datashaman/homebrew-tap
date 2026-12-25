class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v1.26.0/onto-macos-arm64.tar.gz"
    sha256 "493461c94e87c4806004768f84c73e97edb7876e9efcdbd57b6b2254507a6e72"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v1.26.0/onto-linux-x86_64.tar.gz"
    sha256 "a521f693a9fa7f9112f1db46a8ed5be3a6b882a4d0fecec74904ed45407fb607"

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
