class HeredocReplace < Formula
  desc "Edit files from UTF-8 requests without shell heredocs"
  homepage "https://github.com/vp-k/heredoc-replace"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vp-k/heredoc-replace/releases/download/v1.0.0/heredoc-replace_1.0.0_darwin_arm64.tar.gz"
      sha256 "0bb9ab9acaa11c9910bac5af1b6a60eaa4bdb8602da6f4b0704aa8ecb7299007"
    end

    on_intel do
      url "https://github.com/vp-k/heredoc-replace/releases/download/v1.0.0/heredoc-replace_1.0.0_darwin_amd64.tar.gz"
      sha256 "4c87fd81430072c87ae00219b8161ad0bddb7e2ab4c4d54ec6800fbdcf1377c9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vp-k/heredoc-replace/releases/download/v1.0.0/heredoc-replace_1.0.0_linux_arm64.tar.gz"
      sha256 "c4ab5d1bb18b929825b0785e831757a171bcd26dc99b92238eeb2fdf14a930b6"
    end

    on_intel do
      url "https://github.com/vp-k/heredoc-replace/releases/download/v1.0.0/heredoc-replace_1.0.0_linux_amd64.tar.gz"
      sha256 "d7ffcb51b94ac779bc14dc96b7f7652809b118fb70a2286de742644b99ccbb1b"
    end
  end

  def install
    bin.install "heredoc-replace"
    pkgshare.install "LICENSE", "third_party"
  end

  test do
    assert_equal "heredoc-replace v#{version}", shell_output("#{bin}/heredoc-replace --version").strip
  end
end
