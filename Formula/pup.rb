# Unless explicitly stated otherwise all files in this repository are licensed
# under the Apache License Version 2.0.
# This product includes software developed at Datadog (https://www.datadoghq.com/).
# Copyright 2026-present Datadog, Inc.

class Pup < Formula
  desc "Go-based command-line wrapper for easy interaction with Datadog APIs"
  homepage "https://github.com/datadog-labs/pup"
  license "Apache-2.0"
  # Some 1.10.0 installs recorded their keg as version "64", which Homebrew
  # compares as newer than any 1.x release and so would never be upgraded.
  version_scheme 1

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/DataDog/pup/releases/download/v2.7.3/pup_2.7.3_Darwin_arm64.tar.gz"
      sha256 "3bdd713cedad5f885456d4a5c5528b1235bd3eb2c3b4795084988180674c25ae"
    else
      url "https://github.com/DataDog/pup/releases/download/v2.7.3/pup_2.7.3_Darwin_x86_64.tar.gz"
      sha256 "c7482a9fff32712b22bdf82d886ffbd7eec6d61aa33ff46241cc40ade62691e8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/DataDog/pup/releases/download/v2.7.3/pup_2.7.3_Linux_arm64.tar.gz"
      sha256 "71bf75f47ddd5653ea5c0c7b8054f584e17b1adbba3126ded64d567e565b3ff9"
    else
      url "https://github.com/DataDog/pup/releases/download/v2.7.3/pup_2.7.3_Linux_x86_64.tar.gz"
      sha256 "12be0bb4a0e10e0209fd7ce047e3cf93348c5aaa15ced38057d62bd91250ad94"
    end
  end

  def install
    bin.install "pup"

    # `pup completions <shell>` prints a completion script generated from the
    # binary's own command tree, so the installed completions match the shipped
    # CLI exactly and are refreshed on every upgrade. Installed for the shells
    # Homebrew supports by default (bash, zsh, fish); `pup completions
    # <shell> --install` remains available for elvish/powershell and for an
    # auto-refreshing loader outside the keg.
    generate_completions_from_executable(bin/"pup", "completions")
  end

  test do
    assert_match "Datadog API CLI", shell_output("#{bin}/pup --help")

    assert_path_exists bash_completion/"pup"
    assert_path_exists zsh_completion/"_pup"
    assert_path_exists fish_completion/"pup.fish"
  end
end
