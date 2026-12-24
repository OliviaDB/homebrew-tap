class Oliviadb < Formula
  desc "Hierarchical database with ACID transactions, DL/I and MCP"
  homepage "https://olivia-db.com/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.6.10/oliviadb-v0.6.10-aarch64-apple-darwin.tar.gz"
      sha256 "17a3e200b906b0d917d8050c0f1bd39b08b37d63b7e78c1cbcd18c6fc627b451"
    end
    on_intel do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.6.10/oliviadb-v0.6.10-x86_64-apple-darwin.tar.gz"
      sha256 "3c637341494565eb8bf025e79fb1b7a2ee7adbbb008a77cf2b7244af2f18ccb1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.6.10/oliviadb-v0.6.10-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cad2aca4a408ad60d97abfa640670de217a050afd9040196f055c2474d97bdd1"
    end
    on_intel do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.6.10/oliviadb-v0.6.10-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "37401bbb979b71d1a70780f274df470f6a3cde1dd7a7e6d8a44feeade61b3297"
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
