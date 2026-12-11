class Skovos < Formula
  desc "Governed AI coding and agent oversight in your terminal"
  homepage "https://github.com/haverAI/skovos-cli"
  version "2.8.1"

  on_macos do
    on_arm do
      url "https://github.com/haverAI/skovos-cli/releases/download/v2.8.1/skovos-2.8.1-macos-arm64.tar.gz"
      sha256 "a791eaee3f38327f5a08f3b04430340e9803da81841f74f08fc7ec8e29ecaf80"
    end
    on_intel do
      url "https://github.com/haverAI/skovos-cli/releases/download/v2.8.1/skovos-2.8.1-macos-x64.tar.gz"
      sha256 "726905a83729c05ba1343521632dc4b21b8eda83598e33fc17758be0422db6f9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/haverAI/skovos-cli/releases/download/v2.8.1/skovos-2.8.1-linux-arm64.tar.gz"
      sha256 "ad47b4abb354e6be9757a082b7bc4b9f6cebc5a3bf40d99de07bf09728caafd7"
    end
    on_intel do
      url "https://github.com/haverAI/skovos-cli/releases/download/v2.8.1/skovos-2.8.1-linux-x64.tar.gz"
      sha256 "7c4148d0dfdd5e3d6213939efeb5ff24dc91756aba3b266f790f8638b0688e75"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"skovos"
  end

  test do
    assert_match "Follow the most recent", shell_output("#{bin}/skovos watch --help")
    assert_equal "#{version} (Skovos)", shell_output("#{bin}/skovos --version").strip
  end
end
