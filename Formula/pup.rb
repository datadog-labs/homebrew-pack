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
      url "https://github.com/DataDog/pup/releases/download/v3.2.3/pup_3.2.3_Darwin_arm64.tar.gz"
      sha256 "89c54876fd628166acbeb1eff8582ec98e6f625dec536765a3915f5f4d13fed2"
    else
      url "https://github.com/DataDog/pup/releases/download/v3.2.3/pup_3.2.3_Darwin_x86_64.tar.gz"
      sha256 "fd91343c97552e30158501927ed1d0fe0b26e2061ccb2ac32c33ccf246180749"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/DataDog/pup/releases/download/v3.2.3/pup_3.2.3_Linux_arm64.tar.gz"
      sha256 "fae7ef3c8e14a0e6ea24517eb4add232baf08a5b577dffce35ea0d2a385263e5"
    else
      url "https://github.com/DataDog/pup/releases/download/v3.2.3/pup_3.2.3_Linux_x86_64.tar.gz"
      sha256 "b62144eb1fa8e722aacac44caf65b4bf887ed23fa6b162628281b4ef32890c4c"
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
