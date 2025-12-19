#!/bin/sh

cat > "$HOME/.vimrc" << EOF
inoremap jk <Esc>

set sw=2 ts=2 sts=2
set et
set nu rnu

let &t_SI = "\e[6 q"
let &t_EI = "\e[2 q"
let mapleader = " "

set rtp+=~/.vim/pack/start/*
set nopaste
EOF

fetch_plugins() {
    command -v git || { echo "no git..bye"; exit 1; }

    tgt_dir="$HOME/.vim/pack/start"
    mkdir -p "$tgt_dir"
    for uri in "$@"; do
        tgt="${uri##*/}"
        tgt="${tgt_dir}/${tgt%.*}"
        
        printf "%s -> %s\n" "$uri" "$tgt"
        git clone "$uri" "$tgt"
    done
}

fetch_plugins \
    "https://github.com/tpope/vim-commentary.git" \
    "https://github.com/tpope/vim-fugitive.git" \
    "https://github.com/tpope/vim-sleuth.git" \
    "https://github.com/sheerun/vim-polyglot.git"

