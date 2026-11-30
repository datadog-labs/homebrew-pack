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
      url "https://github.com/DataDog/pup/releases/download/v2.7.4/pup_2.7.4_Darwin_arm64.tar.gz"
      sha256 "4151fc7e79e389bde264c41a50dca44f8e3c662cc9a5d036c756af0a31c344dc"
    else
      url "https://github.com/DataDog/pup/releases/download/v2.7.4/pup_2.7.4_Darwin_x86_64.tar.gz"
      sha256 "3fb40dce511eb8f821fabefa85e7b7d8d7c1e3dffb466e3bdaea127251bccfec"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/DataDog/pup/releases/download/v2.7.4/pup_2.7.4_Linux_arm64.tar.gz"
      sha256 "d8de769e9bcea110776830dd8f1afa5ee2b1508001cd082256106a8aafa32db4"
    else
      url "https://github.com/DataDog/pup/releases/download/v2.7.4/pup_2.7.4_Linux_x86_64.tar.gz"
      sha256 "669289f0016b9ae6d83f77e895527ef2785777beba5e60d75d3d1dba6f490b7c"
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
