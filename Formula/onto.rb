class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v0.20.0/onto-macos-arm64.tar.gz"
    sha256 "6454f13389a1422ec948f7626ec82361395f8e47399ebabcff9cf47ca7039069"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v0.20.0/onto-linux-x86_64.tar.gz"
    sha256 "394948d00628fef3141b5f36a6f3d6e8cc33cfb4b572b369450a4d795866fe03"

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
