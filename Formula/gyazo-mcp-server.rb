class GyazoMcpServer < Formula
  desc "Local MCP server for Gyazo with HTTP and stdio transport support"
  homepage "https://github.com/ishii-masaki-646/gyazo-mcp-server"
  version "0.9.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ishii-masaki-646/gyazo-mcp-server/releases/download/v0.9.1/gyazo-mcp-server-aarch64-apple-darwin.tar.gz"
      sha256 "847c338f22768564b3826235e052a07901a8ef982133ebf136d2c24c857bc4c4"
    else
      url "https://github.com/ishii-masaki-646/gyazo-mcp-server/releases/download/v0.9.1/gyazo-mcp-server-x86_64-apple-darwin.tar.gz"
      sha256 "44b24adf105c10329d0084e4a4f683d6560e8771c7982d335a8030654f93b273"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ishii-masaki-646/gyazo-mcp-server/releases/download/v0.9.1/gyazo-mcp-server-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1baef9d5c990bef5db1ae704ad281356205c0af113f1ba4f705a2ef2479f6622"
    else
      url "https://github.com/ishii-masaki-646/gyazo-mcp-server/releases/download/v0.9.1/gyazo-mcp-server-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c3d42e8b0fa10adb7ca229eb2d65a1f3e153304ab45947049c09132b955e927b"
    end
  end

  def install
    bin.install "gyazo-mcp-server"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gyazo-mcp-server --version")
  end
end
