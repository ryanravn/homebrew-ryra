class Ryra < Formula
  desc "Manage machines, secrets, deployments and agent workspaces"
  homepage "https://ryra.com"
  version "0.1.150"
  # Proprietary software. Copyright (c) Erlend Ravn Ryan. All rights reserved.
  on_macos do
    depends_on arch: :arm64
    url "https://pkg.ryra.com/bin/ryra-0.1.150-aarch64-apple-darwin.tar.gz"
    sha256 "4eed95e15db4b6626d9782ebbfb0c835448843496c4090812d106763e8a3cb5f"
  end
  on_linux do
    on_arm do
      url "https://pkg.ryra.com/bin/ryra-0.1.150-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8ac0d90dd07d2aa0ab936451903387be9df1d41491c48b93a66a8aacc54715f6"
    end
    on_intel do
      url "https://pkg.ryra.com/bin/ryra-0.1.150-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f4970299a1462b5f0a9fd2559178724f507d557b70d41ff803b57dbbbd5adb4d"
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
