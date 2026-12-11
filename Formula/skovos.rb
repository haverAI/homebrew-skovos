class Skovos < Formula
  desc "Governed AI coding and agent oversight in your terminal"
  homepage "https://github.com/haverAI/skovos-cli"
  version "2.8.0"

  on_macos do
    on_arm do
      url "https://github.com/haverAI/skovos-cli/releases/download/v2.8.0/skovos-2.8.0-macos-arm64.tar.gz"
      sha256 "6913f4d6a4b91d56b3f129dda22a459eca53c81ceba6dcbeebd9bd56cabc178d"
    end
    on_intel do
      url "https://github.com/haverAI/skovos-cli/releases/download/v2.8.0/skovos-2.8.0-macos-x64.tar.gz"
      sha256 "5193d84b241928e242d98729afaf1b28d64386be461993e963de2624b7e554aa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/haverAI/skovos-cli/releases/download/v2.8.0/skovos-2.8.0-linux-arm64.tar.gz"
      sha256 "8b9d1bdfe9096878a1aaa48a270126f255e513cdc11b897a5bdce6326a72377f"
    end
    on_intel do
      url "https://github.com/haverAI/skovos-cli/releases/download/v2.8.0/skovos-2.8.0-linux-x64.tar.gz"
      sha256 "bb1f9a112ff3c12cd32920f76e116ef3d4594ff47bdca4cec6cf6077d421d6cc"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"skovos"
  end

  test do
    assert_equal "#{version} (Skovos)", shell_output("#{bin}/skovos --version").strip
  end
end
