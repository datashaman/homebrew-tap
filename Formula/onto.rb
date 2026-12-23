class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v0.26.0/onto-macos-arm64.tar.gz"
    sha256 "322eb1cabdaf118d457f93a84b05fc700a562dc33bc96c207305b83e4e4742cd"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v0.26.0/onto-linux-x86_64.tar.gz"
    sha256 "6dfe97fffdf7629a4214c571931983cb38e3cf25f252c251f5f1a4190af0e9b0"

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
