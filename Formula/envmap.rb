# Written by cli/packaging/render.py for emsh 0.7.91. Do not edit by hand.
class Envmap < Formula
  desc "EnvMap Privileged Access from the command line (emsh)"
  homepage "https://envmap.tech"
  version "0.7.91"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/ammar-hassoun/envmap/releases/download/v0.7.91/emsh_0.7.91_darwin_arm64.tar.gz"
      sha256 "c2960707a8096ba5dbeaeea9d047acb39f6b0bbec474bc27218f7bd4b0b7526d"
    end
    on_intel do
      url "https://github.com/ammar-hassoun/envmap/releases/download/v0.7.91/emsh_0.7.91_darwin_amd64.tar.gz"
      sha256 "8254fc0b3986af4a37344254c7ff64486be10f28539ddb5804d8b2ea37e0da62"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ammar-hassoun/envmap/releases/download/v0.7.91/emsh_0.7.91_linux_arm64.tar.gz"
      sha256 "5b7bc14d63362c1541680eb20591b149cdd3031de029f5d2d3d3391c4ff14518"
    end
    on_intel do
      url "https://github.com/ammar-hassoun/envmap/releases/download/v0.7.91/emsh_0.7.91_linux_amd64.tar.gz"
      sha256 "6c33bb3aa6ba62dfeb51c1bc60ad6f0e0b99f8c593dc6968298692373fb75c9f"
    end
  end

  def install
    bin.install "emsh"
    generate_completions_from_executable(bin/"emsh", "completion")
  end

  def caveats
    <<~EOS
      Sign in to your portal with:
        emsh login <your portal's address>
    EOS
  end

  test do
    assert_match "emsh 0.7.91", shell_output("#{bin}/emsh version")
  end
end
