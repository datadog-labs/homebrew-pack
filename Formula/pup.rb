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
      url "https://github.com/DataDog/pup/releases/download/v3.0.1/pup_3.0.1_Darwin_arm64.tar.gz"
      sha256 "4694a0080e6b18805bd6616fc349f0463becd4be84d6c2c7b197e9e3cda24906"
    else
      url "https://github.com/DataDog/pup/releases/download/v3.0.1/pup_3.0.1_Darwin_x86_64.tar.gz"
      sha256 "81251f6bf0641396c9172ce586c1fe5b0c7425bd773d44a3061cde6a6d3a5bda"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/DataDog/pup/releases/download/v3.0.1/pup_3.0.1_Linux_arm64.tar.gz"
      sha256 "1474c9d6ba3bf66dfd4ffcc3f155da39177f728439e85577bea98a6243421270"
    else
      url "https://github.com/DataDog/pup/releases/download/v3.0.1/pup_3.0.1_Linux_x86_64.tar.gz"
      sha256 "813c7e4dec8b9934a7cbbfdc31f7204660fcb30e7609029614b74696a51b554f"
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
