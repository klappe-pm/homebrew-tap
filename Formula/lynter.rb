class Lynter < Formula
  desc "Lint and fix notes and code from one lynter.yaml"
  homepage "https://lynter.dev"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/klappe-pm/lynter/releases/download/0.1.0/lynter-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "6a4f792dd44a246fb51d50ba7cf957f9d5313c3c3e60027050472f27c61bf48d"
    end
    on_intel do
      url "https://github.com/klappe-pm/lynter/releases/download/0.1.0/lynter-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "40cbf2cbfd0248449433a0deaf1a63c08472a63edee7e8daf9c738a9eb1099ce"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/klappe-pm/lynter/releases/download/0.1.0/lynter-0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "55da9362f4b74497267558e1b063d14f8e024bc008fa8262e141ec682ed68de1"
    end
    on_intel do
      url "https://github.com/klappe-pm/lynter/releases/download/0.1.0/lynter-0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "395e26cee78b049967565a0f74eb5b41803973854117f1b9aadc479df0b7d92f"
    end
  end

  def install
    bin.install "lynter"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lynter --version")
  end
end
