class CanILoseData < Formula
  desc "Find Kubernetes credentials that can destroy data beyond recovery"
  homepage "https://github.com/mokshitha-y/can-i-lose-data"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/mokshitha-y/can-i-lose-data/releases/download/v0.3.0/can-i-lose-data_v0.3.0_darwin_arm64.tar.gz"
      sha256 "14dc2dbc2042ad90221d795edaef1b7117fb3afc03e2081b561ac13c6c6420a0"
    end
    on_intel do
      url "https://github.com/mokshitha-y/can-i-lose-data/releases/download/v0.3.0/can-i-lose-data_v0.3.0_darwin_amd64.tar.gz"
      sha256 "216a72f2b205a4e22839f9bea0b84431f00e704523d81696d89dae25506af63e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mokshitha-y/can-i-lose-data/releases/download/v0.3.0/can-i-lose-data_v0.3.0_linux_arm64.tar.gz"
      sha256 "f672d3acdcdc66813c2cb03d677a4a98afbabc80be3d7d57d6b2d5cf4046a52c"
    end
    on_intel do
      url "https://github.com/mokshitha-y/can-i-lose-data/releases/download/v0.3.0/can-i-lose-data_v0.3.0_linux_amd64.tar.gz"
      sha256 "09bcf076329e82c617446e527ecad7d109c7da4ef234ccf1ec04cbff89144e9d"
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
