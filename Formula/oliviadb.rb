class Oliviadb < Formula
  desc "Hierarchical database with ACID transactions, DL/I and MCP"
  homepage "https://olivia-db.com/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.6.8/oliviadb-v0.6.8-aarch64-apple-darwin.tar.gz"
      sha256 "5c7e4c684b203a631b389d6b37552b39886890db4122c6e0772cc03329db453f"
    end
    on_intel do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.6.8/oliviadb-v0.6.8-x86_64-apple-darwin.tar.gz"
      sha256 "28746514ab72b9936be4bebd8a15a93a9849e2ac4ada3f2948f03786d3cb94fa"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.6.8/oliviadb-v0.6.8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0d103c64c608478b3379b245b83f494a266541c7026eb00150770a2be6c7d9d2"
    end
    on_intel do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.6.8/oliviadb-v0.6.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ae0a426dfbcd16f54871c0a85164948c2555feb99b0e94b4163feb9c0e18e695"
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
