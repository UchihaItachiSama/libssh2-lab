# libssh2-lab

Development environment for experimenting with libssh2 library and examples.

## Quick Start

1. Clone this repository with submodules:

   ```shell
   git clone --recursive https://github.com/UchihaItachiSama/libssh2-lab.git
   cd libssh2-lab
   ```

   Or if you already cloned without `--recursive`:

   ```shell
   git submodule init
   git submodule update
   ```

2. Open in VS Code and reopen in [devcontainer](https://code.visualstudio.com/docs/devcontainers/containers)

3. The environment will automatically build libssh2 on first launch

## Project Structure

```shell
libssh2-lab/
├── .devcontainer/     # Dev container configuration
├── libssh2/           # libssh2 source (git submodule)
├── install/           # Installation directory (generated)
└── README.md          
```

## libssh2 Development Environment

Available commands:

- `build-libssh2`       - Build libssh2 library and examples
- `build-libssh2 clean` - Clean and rebuild from scratch

Quick start:

  1. Edit source files in `/workspace/libssh2/`
  2. Run `build-libssh2` to compile
  3. Run examples directly from build directory

Examples location after build:

- `/workspace/libssh2/build/example/`

Example usage:

```shell
  cd /workspace/libssh2/build/example
  ./scp <host> <user> <pass> <local> <remote>
  ./ssh2 <host> <user> <pass>
  ./sftp <host> <user> <pass> <remote_file> <local_file>
```

Note: Libraries are installed to `/workspace/install` to avoid needing `sudo`
