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
      url "https://github.com/DataDog/pup/releases/download/v3.0.4/pup_3.0.4_Darwin_arm64.tar.gz"
      sha256 "c8598ccd028611ccf0be5aef652479a2eb47d5ccfdd9ed929b49fd983a599d99"
    else
      url "https://github.com/DataDog/pup/releases/download/v3.0.4/pup_3.0.4_Darwin_x86_64.tar.gz"
      sha256 "e465be89e3bb4d271a8d4ed501ff26ef744e605cdd67df95e81d72ce74f8de11"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/DataDog/pup/releases/download/v3.0.4/pup_3.0.4_Linux_arm64.tar.gz"
      sha256 "71f72fcf7b1dc093119d011557956ff3cc5c90f7d8b648becb8451e02fe21f27"
    else
      url "https://github.com/DataDog/pup/releases/download/v3.0.4/pup_3.0.4_Linux_x86_64.tar.gz"
      sha256 "4b67bb32a4735d503c2f3bb7f293aac86a62d574f50166d5576783341c1f507d"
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
