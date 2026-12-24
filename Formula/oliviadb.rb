class Oliviadb < Formula
  desc "Hierarchical database with ACID transactions, DL/I and MCP"
  homepage "https://olivia-db.com/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.6.13/oliviadb-v0.6.13-aarch64-apple-darwin.tar.gz"
      sha256 "cbe80d83379399c998c32c7cb12535d319f08ea41de2f19eaab0763a13b166d5"
    end
    on_intel do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.6.13/oliviadb-v0.6.13-x86_64-apple-darwin.tar.gz"
      sha256 "da14d07e7098599a39042912fb1fd21ab5430ba49df966058b92c152a6074afd"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.6.13/oliviadb-v0.6.13-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "484a501f1cec6670e85731bbfb6ebfe4c02f8a49cc197a8088909e0455f70036"
    end
    on_intel do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.6.13/oliviadb-v0.6.13-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e867f85df65b3fc78f986abb549e9a118f47b5b515d2e34ea018e7bfed041c0c"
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
