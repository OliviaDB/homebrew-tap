class Oliviadb < Formula
  desc "Hierarchical database with ACID transactions, DL/I and MCP"
  homepage "https://olivia-db.com/"
  version "0.5.5"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.5.5/oliviadb-v0.5.5-aarch64-apple-darwin.tar.gz"
      sha256 "aa7725afdac25978ac966c0fb4d5157923e41b38320c68e8bd691133449a3431"
    end
    on_intel do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.5.5/oliviadb-v0.5.5-x86_64-apple-darwin.tar.gz"
      sha256 "380168c25a07afb2d92602faa5c5cd2912e35a9ba31c9224a213f281c25880cc"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.5.5/oliviadb-v0.5.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f7dc4ad68cc9f3153c23aeb6590f9239049976661ffea66a02186e10a3fe6144"
    end
    on_intel do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.5.5/oliviadb-v0.5.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "08961b1a67f5d965351aeaa11895edbcd177122b080d605f6c53fe460d505c35"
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
