class Zshref < Formula
  desc "Offline zsh reference for agents and scripts: CLI and MCP server"
  homepage "https://github.com/carlwr/zsh-lexicon/tree/main/crates/zshref"
  url "https://static.crates.io/crates/zshref/zshref-0.1.1.crate"
  sha256 "4ca0223c9f1314e1c242c380a8edb77f70d1dfadb1ed7f36820b06bac0907597"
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
