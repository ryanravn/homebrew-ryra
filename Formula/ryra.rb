class Ryra < Formula
  desc "Manage machines, secrets, deployments and agent workspaces"
  homepage "https://ryra.com"
  version "0.1.141"
  # Proprietary software. Copyright (c) Erlend Ravn Ryan. All rights reserved.
  on_macos do
    depends_on arch: :arm64
    url "https://pkg.ryra.com/bin/ryra-0.1.141-aarch64-apple-darwin.tar.gz"
    sha256 "c83d3d1ed6743a84dfa657e8c3ff7e1d2916050728256355017d291eb1bb9c6a"
  end
  on_linux do
    on_arm do
      url "https://pkg.ryra.com/bin/ryra-0.1.141-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3c3c61902cf041b39d5d3751b865cf62434476f16ed80be9a6f3227549d6e484"
    end
    on_intel do
      url "https://pkg.ryra.com/bin/ryra-0.1.141-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "91b738466414b9d37a455efd12acd788d3507f16ecb7822e6ea6bd47b8cb5d42"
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
