class Oliviadb < Formula
  desc "Hierarchical database with ACID transactions, DL/I and MCP"
  homepage "https://olivia-db.com/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.6.1/oliviadb-v0.6.1-aarch64-apple-darwin.tar.gz"
      sha256 "9b4ad1f732b76721b30835e8c9a38fb5b35209a9427713a9740fbee53201182f"
    end
    on_intel do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.6.1/oliviadb-v0.6.1-x86_64-apple-darwin.tar.gz"
      sha256 "11b48207598bf427d2cfcb444adb148b5170223363570f8d988b6e85dc4f6088"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.6.1/oliviadb-v0.6.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2130820b6a2c98830e154ba2ff84f573e0aa8349ee01d580794dffaa54ac3bef"
    end
    on_intel do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.6.1/oliviadb-v0.6.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "596b42f36f5ecdfd09ccee31e0e0fdeda52077ee909134eb7912c6441be5fabe"
    end
  end

  def install
    bin.install "oliviadb", "oliviadb-server", "oliviadb-sql-server", "oliviadb-mcp", "oliviadb-lsp"
    lib.install Dir["liboliviadb_dli*"]
    include.install "oliviadb_dli.h"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/oliviadb --version")
  end
end
