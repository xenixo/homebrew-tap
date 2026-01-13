# frozen_string_literal: true

# Homebrew formula for mcp-adapter
# To install: brew install xenixo/tap/mcp-adapter
class McpAdapter < Formula
  desc "CLI tool for discovering, installing, and running MCP servers"
  homepage "https://github.com/xenixo/mcp-adapter"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/xenixo/mcp-adapter/releases/download/v#{version}/mcp-adapter-darwin-arm64"
      sha256 "3ca5bf6c8697903c40ebb5f1e5906e4fcc704e10cf7d6330e66418b4b7391df8"

      def install
        bin.install "mcp-adapter-darwin-arm64" => "mcp-adapter"
      end
    end

    on_intel do
      url "https://github.com/xenixo/mcp-adapter/releases/download/v#{version}/mcp-adapter-darwin-amd64"
      sha256 "d58da686cb0092993d08afb715a3749a2a1a2382213d8e4cbeb59e626fd28829"

      def install
        bin.install "mcp-adapter-darwin-amd64" => "mcp-adapter"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/xenixo/mcp-adapter/releases/download/v#{version}/mcp-adapter-linux-amd64"
      sha256 "e496c105ccdc3137dcc0f128b8aaf67404323623c94fa822b577d57b69364e1d"

      def install
        bin.install "mcp-adapter-linux-amd64" => "mcp-adapter"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mcp-adapter version")
  end
end
