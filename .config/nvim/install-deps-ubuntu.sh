#!/bin/bash

# installs dependencies for ubuntu
#
# tested on ubuntu 24.10

set -euo pipefail


sudo apt-get install -y \
    neovim \
    fzf \
    ripgrep \
    bat \
    tree-sitter-cli

