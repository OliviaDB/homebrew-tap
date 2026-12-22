class Oliviadb < Formula
  desc "Hierarchical database with ACID transactions, DL/I and MCP"
  homepage "https://olivia-db.com/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.6.5/oliviadb-v0.6.5-aarch64-apple-darwin.tar.gz"
      sha256 "3b25208a4587b150948247c77d339b35c417dbada88836f8173b78f69e4933cf"
    end
    on_intel do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.6.5/oliviadb-v0.6.5-x86_64-apple-darwin.tar.gz"
      sha256 "ff3ea8f0ca35254ed6963e0daec40e4d6b169790828f1512f6475f732e3b6435"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.6.5/oliviadb-v0.6.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8f430b320670515a8876e41eea2c5a424084afc80e8cf7847cc5b05a3babb51e"
    end
    on_intel do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.6.5/oliviadb-v0.6.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0f8c80290a18ae03c9959c1a6945aa7ab1e024970f1754fdf04885bb167068f4"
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
