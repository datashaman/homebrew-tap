class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v1.13.0/onto-macos-arm64.tar.gz"
    sha256 "936c3bd3513c9ac0413332944fb53e76994ae3ba33c08806635498d0831c71f0"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v1.13.0/onto-linux-x86_64.tar.gz"
    sha256 "e421ea0d3e953751e3ab580c29ac24127caf348d2599db92cc2d410619117fc1"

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
