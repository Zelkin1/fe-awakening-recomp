W="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
export RUSTUP_HOME="$W/tools/rust/rustup"
export CARGO_HOME="$W/tools/rust/cargo"
export PATH="$CARGO_HOME/bin${MINGW:+:$MINGW}:$PATH"
export CC=gcc AR=ar
# Rust links with its own MinGW libraries, since a MinGW older than the
# toolchain (such as the gcc 13 of an old MSYS2) builds programs that crash
# when they start. gcc stays the C compiler.
export CARGO_TARGET_X86_64_PC_WINDOWS_GNU_RUSTFLAGS="-C link-self-contained=yes"
