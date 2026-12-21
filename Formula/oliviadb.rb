class Oliviadb < Formula
  desc "Hierarchical database with ACID transactions, DL/I and MCP"
  homepage "https://olivia-db.com/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.6.4/oliviadb-v0.6.4-aarch64-apple-darwin.tar.gz"
      sha256 "ff8c6bfe5640a208e68d5fe6f699e92f0156c5fae8323d26b6e8926a6d2d3e83"
    end
    on_intel do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.6.4/oliviadb-v0.6.4-x86_64-apple-darwin.tar.gz"
      sha256 "3188931e19ac3025b2cc7e4490e39f7fb4ffb9ef4236e8c65aa102428dd80fc4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.6.4/oliviadb-v0.6.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "14f8a5ac1770dac118456f8963be4404cc1adc56d71fdbad80621dc142e2eb76"
    end
    on_intel do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.6.4/oliviadb-v0.6.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bf10d23308a378bbee29e9c34879d8e3ea7d44379c7c56495824dead6e2fcb91"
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
