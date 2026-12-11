class SkovosWatcher < Formula
  desc "Watch local agent sessions in your terminal"
  homepage "https://github.com/haverAI/skovos-watcher-releases"
  version "0.1.0-preview.2"

  on_macos do
    on_arm do
      url "https://github.com/haverAI/skovos-watcher-releases/releases/download/v0.1.0-preview.2/skovos-watcher-macos-arm64.tar.gz"
      sha256 "2d4d5e2f212127d6fde11ac82fc18b8c4ba95a8ffadd3479fac6a7c6fd5357ce"
    end
    on_intel do
      url "https://github.com/haverAI/skovos-watcher-releases/releases/download/v0.1.0-preview.2/skovos-watcher-macos-x64.tar.gz"
      sha256 "b30d5223d6656965d2ba86a7207dceb481d1cddf4ae80d5f987491e171df093e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/haverAI/skovos-watcher-releases/releases/download/v0.1.0-preview.2/skovos-watcher-linux-arm64.tar.gz"
      sha256 "088427d8738f8513c723e99e9d241af9371dfd2966fc70e15b324d570230ba7b"
    end
    on_intel do
      url "https://github.com/haverAI/skovos-watcher-releases/releases/download/v0.1.0-preview.2/skovos-watcher-linux-x64.tar.gz"
      sha256 "c4b463180497eafabc7151fbcb3193ffbbdb50c4798787b2116f875792b7c4ff"
    end
  end

  def install
    bin.install "skovos-watcher"
  end

  test do
    session = testpath/"projects/demo/test.jsonl"
    session.dirname.mkpath
    session.write(%q({"type":"user","message":{"role":"user","content":"local smoke test"}}))
    output = shell_output("#{bin}/skovos-watcher --projects #{testpath}/projects --no-agent --no-desktop --dump 90 24")
    assert_match "session test", output
  end
end
