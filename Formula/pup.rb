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
      url "https://github.com/DataDog/pup/releases/download/v3.2.8/pup_3.2.8_Darwin_arm64.tar.gz"
      sha256 "c0df40b4bd34b12dcb22daff4e2631596e2c7ac4bc42a9d6aca4dfa71c2be100"
    else
      url "https://github.com/DataDog/pup/releases/download/v3.2.8/pup_3.2.8_Darwin_x86_64.tar.gz"
      sha256 "59a4033a9d6148a14628b3370c1c0cc83fb01c47e1c96cae60812b33e39a5069"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/DataDog/pup/releases/download/v3.2.8/pup_3.2.8_Linux_arm64.tar.gz"
      sha256 "a006c975cd318ed246b56172d09ebda636e803adf6e53adad3c69a002056bcd0"
    else
      url "https://github.com/DataDog/pup/releases/download/v3.2.8/pup_3.2.8_Linux_x86_64.tar.gz"
      sha256 "0cac0cadf5fb8ee4007bca213b430d2746f6435089aaf8a587295df39470daad"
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
