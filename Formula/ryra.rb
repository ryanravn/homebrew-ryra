class Ryra < Formula
  desc "Manage machines, secrets, deployments and agent workspaces"
  homepage "https://ryra.com"
  version "0.1.143"
  # Proprietary software. Copyright (c) Erlend Ravn Ryan. All rights reserved.
  on_macos do
    depends_on arch: :arm64
    url "https://pkg.ryra.com/bin/ryra-0.1.143-aarch64-apple-darwin.tar.gz"
    sha256 "59e619af9e9da94a96828af1e955154b94477e50c797f494624171ca7ba5e268"
  end
  on_linux do
    on_arm do
      url "https://pkg.ryra.com/bin/ryra-0.1.143-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0b222caa480044af54b281b159a8efca51a1da735722c05694ec7bcd6f3e5f72"
    end
    on_intel do
      url "https://pkg.ryra.com/bin/ryra-0.1.143-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8426163adfe6f33e97e88cb8597773eca2f77dd5d47c47ed8898d1114d452a51"
    end
  end
  def install
    bin.install "ryra"
    (pkgshare/"licenses").install "licenses/acknowledgements.txt"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/ryra --version")
  end
end
