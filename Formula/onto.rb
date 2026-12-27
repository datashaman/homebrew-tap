class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v1.46.0/onto-macos-arm64.tar.gz"
    sha256 "f291e7143d7f0bbc68e14076006c7d1573ece9140fce13fd65a4602bacc27fd2"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v1.46.0/onto-linux-x86_64.tar.gz"
    sha256 "abf133fb213f73820f3836bec76d5368f19d5d6a56f0e6f6932e0cca66c0244e"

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
