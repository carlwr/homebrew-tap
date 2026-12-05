class Zshref < Formula
  desc "Offline zsh reference for agents and scripts: CLI and MCP server"
  homepage "https://github.com/carlwr/zsh-lexicon/tree/main/crates/zshref"
  url "https://static.crates.io/crates/zshref/zshref-0.1.0.crate"
  sha256 "d6460d3f24daf3dda8eb8129221d93ee540610ec019b5a82dcfdc4e82a98630c"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(features: "mcp")
    generate_completions_from_executable(bin/"zshref", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zshref --version")
    assert_match '"category":"option"', shell_output("#{bin}/zshref docs --key=AUTO_CD")

    json = <<~JSON
      {"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2025-06-18","capabilities":{},"clientInfo":{"name":"brew","version":"0"}}}
    JSON
    assert_match '"name":"zshref-mcp"', pipe_output(bin/"zshref-mcp", json, 0)
  end
end
