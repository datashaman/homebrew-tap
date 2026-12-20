class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  version "0.1.0"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v#{version}/onto-macos-arm64.tar.gz"
    sha256 "cc3bb75b38f20607e662cc17a2a21bacc29d6fd18c44814b55f145cd85691214"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v#{version}/onto-linux-x86_64.tar.gz"
    sha256 "98a9282395395fdfc3b58b3ef3dfd8d2505bdc86ea3f88917ca9a4c40ed641c4"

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
