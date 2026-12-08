class Sled < Formula
  desc "Command-line utility for Advent of Code"
  homepage "https://github.com/pyrmont/sled"
  version "0.2.1"

  on_macos do
    on_arm do
      url "https://github.com/pyrmont/sled/releases/download/v#{version}/sled-v#{version}-macos-aarch64.tar.gz"
      sha256 "c49f003f147d7200107a11c89884a65fa0dc0467ee0cd8cec2154f9f5d215512"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pyrmont/sled/releases/download/v#{version}/sled-v#{version}-linux-aarch64.tar.gz"
      sha256 "8e28445a14827eaef1a00882a20d130fd8c23a138a9d965f568c18d4e352867b"
    end

    on_intel do
      url "https://github.com/pyrmont/sled/releases/download/v#{version}/sled-v#{version}-linux-x86_64.tar.gz"
      sha256 "9124fa01b6a57ee85cf031d978dd5dcdd56e8a93b4ec86c90ef18af429ae7b2e"
    end
  end

  def install
    bin.install "sled"
    man1.install "sled.1"
    doc.install "README.md", "LICENSE"
  end

  test do
    assert_match "sled", shell_output("#{bin}/sled --help")
  end
end
