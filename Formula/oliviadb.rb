class Oliviadb < Formula
  desc "Hierarchical database with ACID transactions, DL/I and MCP"
  homepage "https://olivia-db.com/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.6.12/oliviadb-v0.6.12-aarch64-apple-darwin.tar.gz"
      sha256 "3f48709e3061f10c655a6c4a8ca392e09d976d700baafb4ff25f5500e43dbbf4"
    end
    on_intel do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.6.12/oliviadb-v0.6.12-x86_64-apple-darwin.tar.gz"
      sha256 "f52a1e740236b2460f614df7f44bb83f24263e30e2122000f68c7546cb40a0c1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.6.12/oliviadb-v0.6.12-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a169425ce41aa2128352888bc95c376ad34a63376b7a53281f383e1985558067"
    end
    on_intel do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.6.12/oliviadb-v0.6.12-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c69b8f881785e873bfa9e43ac10cc7bb676f32a14ab3e34f95fff08e1fbaac87"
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
