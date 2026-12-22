class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v0.18.0/onto-macos-arm64.tar.gz"
    sha256 "66944cf67e2ab399cc5249c0a1cc7f0d2d7a0351e4496d91086bcc29271f623d"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v0.18.0/onto-linux-x86_64.tar.gz"
    sha256 "ee2e67823b97b6c411c990dc921fa0d77eb3a846ee87c48734eb8def9f21b74d"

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
