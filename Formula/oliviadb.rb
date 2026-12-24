class Oliviadb < Formula
  desc "Hierarchical database with ACID transactions, DL/I and MCP"
  homepage "https://olivia-db.com/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.6.11/oliviadb-v0.6.11-aarch64-apple-darwin.tar.gz"
      sha256 "fe3514f03ea2961e5ce4b7f1337969a6986d187f9f429a542c778a472e01942b"
    end
    on_intel do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.6.11/oliviadb-v0.6.11-x86_64-apple-darwin.tar.gz"
      sha256 "e71a3d2121f81c844c35578d2ac420d54fd833e912beb4599b1844db63530f10"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.6.11/oliviadb-v0.6.11-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "13640749a0099edb3be236a5043699f047bf5d44831794c038f6ec1e1a9d1e95"
    end
    on_intel do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.6.11/oliviadb-v0.6.11-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2267fdd6b81fdbb8f86c6303648f4877fda5c0b5bc82473837fd3823144c1cd6"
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
