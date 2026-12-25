class Oliviadb < Formula
  desc "Hierarchical database with ACID transactions, DL/I and MCP"
  homepage "https://olivia-db.com/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.7.0/oliviadb-v0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "04856ad29d70afda81fb4e6b78346e45d94e305b86a743cb053d091d979e4958"
    end
    on_intel do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.7.0/oliviadb-v0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "7e5356c69b7ec123175f406bdc6206e116ce484c3e6578e95edb7bfba40a6c2e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.7.0/oliviadb-v0.7.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "20bb7efc546fd850ce205fa7dd7517fc244e92bc4dabb9c8fd4f4d967c5ffd0f"
    end
    on_intel do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.7.0/oliviadb-v0.7.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "42b1d2ca8dec3e2223643bd83ab3597c6a4e1c1fd3ab284c8405473a43993e79"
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
