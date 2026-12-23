class Oliviadb < Formula
  desc "Hierarchical database with ACID transactions, DL/I and MCP"
  homepage "https://olivia-db.com/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.6.9/oliviadb-v0.6.9-aarch64-apple-darwin.tar.gz"
      sha256 "d77a08c5ba90a03aa50103d3076370cff4c3aaf97908cf5b1f8a978b55314a7a"
    end
    on_intel do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.6.9/oliviadb-v0.6.9-x86_64-apple-darwin.tar.gz"
      sha256 "7f9fa45778a99deb83c4c80fedef6f1d0674d38a86f637789873848ed2e7699a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.6.9/oliviadb-v0.6.9-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "50addc1ff23f0bc04fb1ce2414f760fb79c3622994bc7ec30fb8a1f96c27effb"
    end
    on_intel do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.6.9/oliviadb-v0.6.9-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7b77f127f1e53c93c92b131154c31b40439ba0c009b4d6d799c99bd5b302f37f"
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
