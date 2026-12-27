class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v1.40.0/onto-macos-arm64.tar.gz"
    sha256 "4c6500606fa0b552496e57e7f81d101eca6f74a8ba3b99be57b5f9e10b0115c4"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v1.40.0/onto-linux-x86_64.tar.gz"
    sha256 "a0f04bcfaf86b53408f2c7d625e623a08650d9af3b567f163d361a2c27db873c"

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
