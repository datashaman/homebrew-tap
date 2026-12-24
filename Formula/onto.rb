class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v1.11.0/onto-macos-arm64.tar.gz"
    sha256 "4744af2b3fb8a74aa1ff72cc60f8300c6f3d0b0f2d866c7ff9c4103ffd5b0036"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v1.11.0/onto-linux-x86_64.tar.gz"
    sha256 "fe8988021132df696321383151a99256f84cfe8edab3b3db2f8e75bd45e7f9c7"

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
