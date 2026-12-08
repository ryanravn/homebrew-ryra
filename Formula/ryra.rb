class Ryra < Formula
  desc "Manage machines, secrets, deployments and agent workspaces"
  homepage "https://ryra.com"
  version "0.1.124"
  # Proprietary software. Copyright (c) Erlend Ravn Ryan. All rights reserved.
  on_macos do
    depends_on arch: :arm64
    url "https://pkg.ryra.com/bin/ryra-0.1.124-aarch64-apple-darwin.tar.gz"
    sha256 "8f14f2f29710d224fb55285e99f8ed9a285397a0d6508f83be412a483af74846"
  end
  on_linux do
    on_arm do
      url "https://pkg.ryra.com/bin/ryra-0.1.124-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4fb45c0ac73b13cd92dd27e0c477499ae6aa594dc21f9d4afb0a5233f47621f4"
    end
    on_intel do
      url "https://pkg.ryra.com/bin/ryra-0.1.124-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6ae350c7645b393b4ecda3d38d3a7d85a8e84a81fcf069c530043402706afa36"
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
