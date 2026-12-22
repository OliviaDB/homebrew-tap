class Oliviadb < Formula
  desc "Hierarchical database with ACID transactions, DL/I and MCP"
  homepage "https://olivia-db.com/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.6.7/oliviadb-v0.6.7-aarch64-apple-darwin.tar.gz"
      sha256 "4184a475caa34c068122d39946c59e8c39edb0018479e7b7f560784035dad729"
    end
    on_intel do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.6.7/oliviadb-v0.6.7-x86_64-apple-darwin.tar.gz"
      sha256 "fae17cb6924ffe743b43b094477f2cab79e6e245bd5b4a062ec9f46eda89a04c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.6.7/oliviadb-v0.6.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c717ffe232ba5b0baee308dae4d4b62f57d6128a1fb249c96f07f890c2e73c0d"
    end
    on_intel do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.6.7/oliviadb-v0.6.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c39b02bea59669183ca5a5617817e6a96ff14d05d27bb25426352024d649616d"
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
