class CanILoseData < Formula
  desc "Find Kubernetes credentials that can destroy data beyond recovery"
  homepage "https://github.com/mochiwright/can-i-lose-data"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/mochiwright/can-i-lose-data/releases/download/v0.4.0/can-i-lose-data_v0.4.0_darwin_arm64.tar.gz"
      sha256 "5ab6314d967f9603c5a34e7b45f0f031128b2cc1a876337778f4a860a24f85c8"
    end
    on_intel do
      url "https://github.com/mochiwright/can-i-lose-data/releases/download/v0.4.0/can-i-lose-data_v0.4.0_darwin_amd64.tar.gz"
      sha256 "a5babba9dfbb3bb4dea010074561bed5112171da25b7ee907d06b87e1b1eef49"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mochiwright/can-i-lose-data/releases/download/v0.4.0/can-i-lose-data_v0.4.0_linux_arm64.tar.gz"
      sha256 "f850d1aa824c8d30fe09287fa5e99fab6c816e3706e116751f6ffdb3ece0e35d"
    end
    on_intel do
      url "https://github.com/mochiwright/can-i-lose-data/releases/download/v0.4.0/can-i-lose-data_v0.4.0_linux_amd64.tar.gz"
      sha256 "c44eec2c98fd162750b1fc4ad2360e2196d2b641b6c71306ad6fa0a672256160"
    end
  end

  def install
    bin.install "can-i-lose-data"
    # Also usable as a kubectl plugin: kubectl can-i-lose-data ...
    bin.install_symlink "can-i-lose-data" => "kubectl-can_i_lose_data"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/can-i-lose-data --version")
    assert_match "--serviceaccount", shell_output("#{bin}/can-i-lose-data 2>&1", 2)
  end
end
