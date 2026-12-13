class Newstail < Formula
  desc "Read RSS and Atom headlines in the terminal"
  homepage "https://github.com/joaomotap/newstail"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/joaomotap/newstail/releases/download/v1.0.1/newstail-1.0.1-aarch64-apple-darwin.tar.gz"
      sha256 "badac940c95cf9794fa79ed94c5425ed9dca382189ac7630a67f02ed83d28534"
    end
    on_intel do
      url "https://github.com/joaomotap/newstail/releases/download/v1.0.1/newstail-1.0.1-x86_64-apple-darwin.tar.gz"
      sha256 "2a9e26976494ffb91275ee23a369d715586fc402e938f13b23366c2fea1f0af9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/joaomotap/newstail/releases/download/v1.0.1/newstail-1.0.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d3d8f67d61d02f71eac946e0c30aee7948cec666ec22952134a5f4136f56040f"
    end
    on_intel do
      url "https://github.com/joaomotap/newstail/releases/download/v1.0.1/newstail-1.0.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e085c6db30b2ac2acfac46d55b237fe91e8ae2f9fbf468812ea8ec2211fe74c4"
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
