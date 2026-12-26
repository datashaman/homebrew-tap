class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v1.28.0/onto-macos-arm64.tar.gz"
    sha256 "5ab62d07a80ece9a1fd48c6b5e5ff38916989e99cb208d4a58ffd26803e90f07"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v1.28.0/onto-linux-x86_64.tar.gz"
    sha256 "a6f4043c4fcdc272b1f15923fbbe4ce2197ad7189259b8a651f4bc946c76e68a"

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
