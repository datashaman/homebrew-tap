class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v1.27.0/onto-macos-arm64.tar.gz"
    sha256 "6db94fe1f9ada4e971c885ccf8428b1ef59a9f05d5b475f50c185513f7396a23"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v1.27.0/onto-linux-x86_64.tar.gz"
    sha256 "7dcba092a5a50ec411ea38c2b08476313b6fa54abbf14977e0b965ff3ef995af"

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
