class SkovosWatcher < Formula
  desc "Watch local agent sessions in your terminal"
  homepage "https://github.com/haverAI/skovos-watcher-releases"
  url "https://github.com/haverAI/skovos-watcher-releases/releases/download/v0.1.0-preview.1/skovos-watcher-macos-x86_64.tar.gz"
  version "0.1.0-preview.1"
  sha256 "310f17acfc15b729b99527c467fe4a34ef0478bd8476ace644abc0a5048ae2ca"

  depends_on :macos
  depends_on arch: :x86_64

  def install
    bin.install "watch_claude" => "skovos-watcher"
  end

  test do
    session = testpath/"projects/demo/test.jsonl"
    session.dirname.mkpath
    session.write(%q({"type":"user","message":{"role":"user","content":"local smoke test"}}))
    output = shell_output("#{bin}/skovos-watcher --projects #{testpath}/projects --no-agent --no-desktop --dump 90 24")
    assert_match "session test", output
  end
end
