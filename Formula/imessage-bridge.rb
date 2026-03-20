class ImessageBridge < Formula
  desc "Lightweight iMessage bridge for AI assistants - reads chat.db, sends via AppleScript"
  homepage "https://github.com/greghughespdx/imessage-bridge"
  url "https://github.com/greghughespdx/imessage-bridge/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "0019dfc4b32d63c1392aa264aed2253c1e0c2fb09216f8e2cc269bbfb8bb49b5"
  license "MIT"

  depends_on :macos

  def install
    bin.install "bridge.py" => "imessage-bridge"
  end

  service do
    run [Formula["python@3"].opt_bin/"python3", opt_bin/"imessage-bridge", "--port", "8432"]
    keep_alive true
    log_path var/"log/imessage-bridge.log"
    error_log_path var/"log/imessage-bridge.log"
  end

  def caveats
    <<~EOS
      Full Disk Access is required to read iMessage history.
      Open System Settings > Privacy & Security > Full Disk Access
      and add Terminal (or your terminal app).

      To start the bridge service:
        brew services start imessage-bridge

      The bridge runs on http://localhost:8432
    EOS
  end

  test do
    assert_match "iMessage Bridge", shell_output("#{bin}/imessage-bridge --help 2>&1", 0)
  end
end
