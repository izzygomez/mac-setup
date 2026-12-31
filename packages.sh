#!/bin/zsh

MAC_SETUP_DIR="${0:A:h}"
source "$MAC_SETUP_DIR/utils/style.sh"

packages_to_install=(
    'bat'
    'chruby' # from https://jekyllrb.com/docs/installation/macos/
    'emacs'
    'exiftool' # tool to read/write metadata in files
    'eza'
    'fastfetch' # finally found out the the thing all of r/unixporn uses (used to use `neofetch`)
    'ffmpeg'
    # the following fzf* packages are used in dotfiles/.../zshrc_macos to
    # enhance tab completion in zsh
    'fzf'     # https://github.com/junegunn/fzf
    'fzf-tab' # https://github.com/Aloxaf/fzf-tab
    'gh'
    'git'
    'git-delta'       # nice tool for better git diffs
    'git-filter-repo' # added when creating https://github.com/izzygomez/gists/
    'git-crypt'       # added as part of https://github.com/izzygomez/dotfiles/pull/58
    'gnupg'
    'go'
    'grep'
    'htop'
    'imagemagick'
    'ipython'
    'jq'   # https://jqlang.org/
    'kubo' # formerly called 'ipfs'
    'less'
    'libusb'
    'md5sha1sum'
    'monero'
    'mosh'
    'node'
    # Java.
    # Per [1], note that following command should be run after installation:
    # sudo ln -sfn $HOMEBREW_PREFIX/opt/openjdk/libexec/openjdk.jdk /Library/Java/JavaVirtualMachines/openjdk.jdk
    # [1] https://formulae.brew.sh/formula/openjdk
    'openjdk'
    # See https://github.com/nvm-sh/nvm for why Brew installation is not
    # recommended. Keeping this line here for posterity & to make it clear that
    # nvm should be installed via script in GitHub repo.
    # 'nvm'
    'poetry'
    'powerlevel10k' # https://github.com/romkatv/powerlevel10k
    'pre-commit'
    'pyenv'
    'ruby-install' # from https://jekyllrb.com/docs/installation/macos/
    'rustup'       # from https://www.rust-lang.org/tools/install
    'shfmt'
    'spek' # https://github.com/alexkay/spek, nice audio spectrum analyzer
    'solidity'
    'source-highlight'
    'tidy-html5'
    'tmux'
    'tree'
    'wget'
    'withgraphite/tap/graphite' # https://graphite.dev/
    'yarn'
    'yt-dlp' # replaces now deprecated (per brew.sh) youtube-dl
    'zsh-autosuggestions'
    'zsh-syntax-highlighting'
)

# Source local-specific packages if the file exists
if [ -f "$MAC_SETUP_DIR/local/local-packages.sh" ]; then
    echo
    echo $BOLD"Loading local packages..."$END
    source "$MAC_SETUP_DIR/local/local-packages.sh"
    # Add local packages to the main array
    if [ -n "${local_packages_to_install[*]}" ]; then
        packages_to_install+=("${local_packages_to_install[@]}")
        echo $ICON_CHECK$BOLD" Added local packages: "$END$DIM${local_packages_to_install[*]}$END
    else
        echo $ICON_ERROR$BOLD$RED" \`local_packages_to_install\` is empty or not set"$END
    fi
fi

# Source and process local-specific package exclusions if the file exists
if [ -f "$MAC_SETUP_DIR/local/local-exclude-packages.sh" ]; then
    echo
    echo $BOLD"Loading local package exclusions..."$END
    source "$MAC_SETUP_DIR/local/local-exclude-packages.sh"

    # Filter out excluded packages using array operations
    if [ -n "${local_exclude_packages[*]}" ]; then
        packages_to_install=(${packages_to_install:|local_exclude_packages})
        echo $ICON_CHECK$BOLD" Excluded local packages: "$END$DIM${local_exclude_packages[*]}$END
    else
        echo $ICON_ERROR$BOLD$RED" \`local_exclude_packages\` is empty or not set"$END
    fi
fi

echo
echo $BOLD"Final package list: "$END$DIM${packages_to_install[*]}$END
