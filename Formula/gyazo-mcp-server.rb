class GyazoMcpServer < Formula
  desc "Local MCP server for Gyazo with HTTP and stdio transport support"
  homepage "https://github.com/ishii-masaki-646/gyazo-mcp-server"
  version "0.9.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ishii-masaki-646/gyazo-mcp-server/releases/download/v0.9.0/gyazo-mcp-server-aarch64-apple-darwin.tar.gz"
      sha256 "3c6e77a4844bfad69747396920e3e2ad66229fc9f6cfada7d984202fde17bd6c"
    else
      url "https://github.com/ishii-masaki-646/gyazo-mcp-server/releases/download/v0.9.0/gyazo-mcp-server-x86_64-apple-darwin.tar.gz"
      sha256 "0867dbc9bbe04b33b3b42294c462fd7957c9a00a329602d456a285700ae69124"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ishii-masaki-646/gyazo-mcp-server/releases/download/v0.9.0/gyazo-mcp-server-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "58903bb5fb193e72e11f0af219631b11c4c5dff13f86b63f09a9403f296f4bc2"
    else
      url "https://github.com/ishii-masaki-646/gyazo-mcp-server/releases/download/v0.9.0/gyazo-mcp-server-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "273740cb00438cb00b039891395f81d8465b8e4b570c6a561a09e773bd45f554"
    end
  end

  def install
    bin.install "gyazo-mcp-server"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gyazo-mcp-server --version")
  end
end
