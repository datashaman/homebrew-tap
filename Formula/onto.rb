class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v0.13.0/onto-macos-arm64.tar.gz"
    sha256 "d8ea99e72aad8b227b6545705b8bb849161ea50b170a05f8504b4a896a03dcdc"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v0.13.0/onto-linux-x86_64.tar.gz"
    sha256 "0b15fc4828551429602b02af854cde69f071cdb5191994f3f7bff1269c0aa536"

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
