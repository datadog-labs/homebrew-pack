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
      url "https://github.com/DataDog/pup/releases/download/v3.2.7/pup_3.2.7_Darwin_arm64.tar.gz"
      sha256 "b0f1dacd8a28575acd91973588786022dbb2464b8051a8a2eee6aa9a39347898"
    else
      url "https://github.com/DataDog/pup/releases/download/v3.2.7/pup_3.2.7_Darwin_x86_64.tar.gz"
      sha256 "ed52f2b93d08982bdf99f45ca47ef032309d1919efa42dbd122db8858efcb824"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/DataDog/pup/releases/download/v3.2.7/pup_3.2.7_Linux_arm64.tar.gz"
      sha256 "f464513b6c90f31f7f3fb4b96a359bf03d131289fd6750e460b08e591d389e49"
    else
      url "https://github.com/DataDog/pup/releases/download/v3.2.7/pup_3.2.7_Linux_x86_64.tar.gz"
      sha256 "a5b6df5758000407787643deb7aed11385020194e0fb3ff1dc5de9b37ecdf5be"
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
