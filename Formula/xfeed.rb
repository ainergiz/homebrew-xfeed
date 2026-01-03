class Xfeed < Formula
  desc "Terminal-based X/Twitter viewer with vim-style navigation"
  homepage "https://github.com/ainergiz/xfeed"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ainergiz/xfeed/releases/download/v#{version}/xfeed-darwin-arm64.tar.gz"
      sha256 "PLACEHOLDER_DARWIN_ARM64"
    end
    on_intel do
      url "https://github.com/ainergiz/xfeed/releases/download/v#{version}/xfeed-darwin-x64.tar.gz"
      sha256 "PLACEHOLDER_DARWIN_X64"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ainergiz/xfeed/releases/download/v#{version}/xfeed-linux-arm64.tar.gz"
      sha256 "PLACEHOLDER_LINUX_ARM64"
    end
    on_intel do
      url "https://github.com/ainergiz/xfeed/releases/download/v#{version}/xfeed-linux-x64.tar.gz"
      sha256 "PLACEHOLDER_LINUX_X64"
    end
  end

  def install
    bin.install "xfeed"
  end

  test do
    assert_match "xfeed", shell_output("#{bin}/xfeed --version")
  end
end
