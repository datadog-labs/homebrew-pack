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
      url "https://github.com/DataDog/pup/releases/download/v3.2.5/pup_3.2.5_Darwin_arm64.tar.gz"
      sha256 "6e75ec7273d7eaedc5d92e47341574f4a0ffb822242050e3f5f71d237c5936f5"
    else
      url "https://github.com/DataDog/pup/releases/download/v3.2.5/pup_3.2.5_Darwin_x86_64.tar.gz"
      sha256 "5af263ce4c83f7f62af4eb048374e1aa1c41eea68f7d7d912628e9d058ac5a67"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/DataDog/pup/releases/download/v3.2.5/pup_3.2.5_Linux_arm64.tar.gz"
      sha256 "ca863ed9c2ad36920b544c9e77365b1b85ef8e9b87860988ff8c4c3bd4948c39"
    else
      url "https://github.com/DataDog/pup/releases/download/v3.2.5/pup_3.2.5_Linux_x86_64.tar.gz"
      sha256 "86e35fb46768d109f916a781a9c621723328e63eb46f47943797a5bee0cb9bd1"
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
