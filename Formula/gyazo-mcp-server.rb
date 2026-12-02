class GyazoMcpServer < Formula
  desc "Local MCP server for Gyazo with HTTP and stdio transport support"
  homepage "https://github.com/ishii-masaki-646/gyazo-mcp-server"
  version "0.8.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ishii-masaki-646/gyazo-mcp-server/releases/download/v0.8.0/gyazo-mcp-server-aarch64-apple-darwin.tar.gz"
      sha256 "be73e0a8cdaa9be3f58958f2be089ba4d4ad6ed1ddc51c0eb32720a41e729c90"
    else
      url "https://github.com/ishii-masaki-646/gyazo-mcp-server/releases/download/v0.8.0/gyazo-mcp-server-x86_64-apple-darwin.tar.gz"
      sha256 "14be07df3d08fd9f6819517bea0654ea6d88328c07d91cbebcc47bfa5cdea5df"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ishii-masaki-646/gyazo-mcp-server/releases/download/v0.8.0/gyazo-mcp-server-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5b38c092df65770473e6d57d09024f39b4cf553d87176dd1fa0d658e12a4e7eb"
    else
      url "https://github.com/ishii-masaki-646/gyazo-mcp-server/releases/download/v0.8.0/gyazo-mcp-server-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6294edbb2eb1bbd2266e23161790b6bd26b7506e7a36440d6fa8db9ec9a18979"
    end
  end

  def install
    bin.install "gyazo-mcp-server"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gyazo-mcp-server --version")
  end
end
