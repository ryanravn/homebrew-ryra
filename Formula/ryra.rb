class Ryra < Formula
  desc "Manage machines, secrets, deployments and agent workspaces"
  homepage "https://ryra.com"
  version "0.1.126"
  # Proprietary software. Copyright (c) Erlend Ravn Ryan. All rights reserved.
  on_macos do
    depends_on arch: :arm64
    url "https://pkg.ryra.com/bin/ryra-0.1.126-aarch64-apple-darwin.tar.gz"
    sha256 "cb73e0b234e68ee4c663f651f3403d431b9affb526a967959be84b8853376ee1"
  end
  on_linux do
    on_arm do
      url "https://pkg.ryra.com/bin/ryra-0.1.126-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fa361702617b6c912f56a98c8a2a6f4deac8a319a58bde37662bcb7a5c50b4e0"
    end
    on_intel do
      url "https://pkg.ryra.com/bin/ryra-0.1.126-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bef36b55219f15ea977b3988449b6082dd0402f53fd12d541704e3c347c36d91"
    end
  end
  def install
    bin.install "ryra"
    (pkgshare/"licenses").install "licenses/herdr-ui.txt"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/ryra --version")
  end
end
