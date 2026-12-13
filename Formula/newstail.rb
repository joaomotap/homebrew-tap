class Newstail < Formula
  desc "Read RSS and Atom headlines in the terminal"
  homepage "https://github.com/joaomotap/newstail"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/joaomotap/newstail/releases/download/v1.0.0/newstail-1.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "4bc00ad3d9918a420ed553de5da54e3b61c0286be109093657aa3f3b6bb96613"
    end
    on_intel do
      url "https://github.com/joaomotap/newstail/releases/download/v1.0.0/newstail-1.0.0-x86_64-apple-darwin.tar.gz"
      sha256 "5439ffa487d4a44eb707da084c0ec69e5da8a410d6955f1b65b4866c8f29645e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/joaomotap/newstail/releases/download/v1.0.0/newstail-1.0.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c541fdb57f77df97f0e1f866a2354c9b321c151c85cd14a4aa92a875d8938656"
    end
    on_intel do
      url "https://github.com/joaomotap/newstail/releases/download/v1.0.0/newstail-1.0.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e7dd6e2ed204279cbd16d45cc6cc577970f9d3bcfb298a7a324b452c51c5b4c1"
    end
  end

  def install
    bin.install "newstail"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/newstail --version")
    assert_match "BBC World", shell_output("#{bin}/newstail list")
  end
end
