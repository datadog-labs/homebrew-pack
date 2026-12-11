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
      url "https://github.com/DataDog/pup/releases/download/v3.2.2/pup_3.2.2_Darwin_arm64.tar.gz"
      sha256 "35410fbe9243587f629203f760d62fd4cd03b765bc2b845f7c05323bcce54782"
    else
      url "https://github.com/DataDog/pup/releases/download/v3.2.2/pup_3.2.2_Darwin_x86_64.tar.gz"
      sha256 "c7130af9e2427e6012128ada5df683e36e549c2ceba51a5b53195bec387c2acd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/DataDog/pup/releases/download/v3.2.2/pup_3.2.2_Linux_arm64.tar.gz"
      sha256 "8e59b77b9578d9773b5de9a26c457c2eb99c452cbb46a3bbefc48a37f8b2e784"
    else
      url "https://github.com/DataDog/pup/releases/download/v3.2.2/pup_3.2.2_Linux_x86_64.tar.gz"
      sha256 "c9385dc0300857c164895ab9a754a441db66c916ff45420435748e8f0bd493c9"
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
