class Oliviadb < Formula
  desc "Hierarchical database with ACID transactions, DL/I and MCP"
  homepage "https://olivia-db.com/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.6.0/oliviadb-v0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "a21365e5d1b95f0b0ac30234d7e56fb092f619e457a40b7de3ca6f7d616fe922"
    end
    on_intel do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.6.0/oliviadb-v0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "f54b89afb094cf5c51a03e380c1828561c14e28a4ad1e0cef288aeef20e58e3a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.6.0/oliviadb-v0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "133ba1bb0bf3685cb8e507947320b06c44ec91d00a15c3ee4a602cc1aee8fd62"
    end
    on_intel do
      url "https://github.com/OliviaDB/oliviadb/releases/download/v0.6.0/oliviadb-v0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8310a173372dd0c0d2e9dc534cc1e250b56caf34a34958d2203382ec3f1fbb62"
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
