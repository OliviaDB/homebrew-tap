class Oliviadb < Formula
  desc "Hierarchical database with ACID transactions, DL/I and MCP"
  homepage "https://olivia-db.com/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.6.6/oliviadb-v0.6.6-aarch64-apple-darwin.tar.gz"
      sha256 "c2bb0389ebba08a0d848229437b93c94e5c0d160ed811ee2a476cb70ab2780ad"
    end
    on_intel do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.6.6/oliviadb-v0.6.6-x86_64-apple-darwin.tar.gz"
      sha256 "5e4fd1b5c5f4cbba84adb5629d5669b73859191faba45087fdf0bd0f43ba01c8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.6.6/oliviadb-v0.6.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "719b194fe98354f30c8451d5ebf738d013a6ffcc1cae4376c1e4a60d79a86f4f"
    end
    on_intel do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.6.6/oliviadb-v0.6.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "52a08e0081d7b202e0b679ed06537ff1a08f07886ce97db59d7e2339ce1a74a8"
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
