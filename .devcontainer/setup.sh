#!/bin/bash
set -e

echo "Setting up libssh2 development environment..."

mkdir -p ~/.local/bin

if ! echo $PATH | grep -q "$HOME/.local/bin"; then
    echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc
    echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.zshrc 2>/dev/null || true
    export PATH="$HOME/.local/bin:$PATH"
fi

if ! grep -q "LD_LIBRARY_PATH=/workspace/install/lib" ~/.bashrc; then
    echo 'export LD_LIBRARY_PATH=/workspace/install/lib:$LD_LIBRARY_PATH' >> ~/.bashrc
    echo 'export LD_LIBRARY_PATH=/workspace/install/lib:$LD_LIBRARY_PATH' >> ~/.zshrc 2>/dev/null || true
fi
export LD_LIBRARY_PATH=/workspace/install/lib:$LD_LIBRARY_PATH

cat > ~/.local/bin/build-libssh2 << 'EOF'
#!/bin/bash
set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${YELLOW}Building libssh2...${NC}"

cd /workspace/libssh2

# Clean previous build if requested
if [ "$1" == "clean" ]; then
    echo -e "${YELLOW}Cleaning previous build...${NC}"
    rm -rf build
fi

# Create build directory
mkdir -p build
cd build

# Configure
echo -e "${YELLOW}Configuring...${NC}"
cmake .. \
    -DCMAKE_BUILD_TYPE=Debug \
    -DBUILD_SHARED_LIBS=ON \
    -DBUILD_EXAMPLES=ON \
    -DBUILD_TESTING=ON \
    -DCRYPTO_BACKEND=OpenSSL \
    -DENABLE_ZLIB_COMPRESSION=ON \
    -DCMAKE_INSTALL_PREFIX=/workspace/install

# Build
echo -e "${YELLOW}Building...${NC}"
make -j$(nproc)

# Install locally (no sudo needed)
echo -e "${YELLOW}Installing to /workspace/install...${NC}"
make install

echo -e "${GREEN}Build complete!${NC}"
echo -e "${GREEN}Examples are in: /workspace/libssh2/build/example/${NC}"
EOF

chmod +x ~/.local/bin/build-libssh2

mkdir -p /workspace/.devcontainer
cat > /workspace/.devcontainer/welcome.txt << 'EOF'
========================================
libssh2 Development Environment Ready!
========================================

Available commands:
  build-libssh2       - Build libssh2 library and examples
  build-libssh2 clean - Clean and rebuild from scratch

Quick start:
  1. Edit source files in /workspace/libssh2/
  2. Run 'build-libssh2' to compile
  3. Run examples directly from build directory

Examples location after build:
  /workspace/libssh2/build/example/

Example usage:
  cd /workspace/libssh2/build/example
  ./scp <host> <user> <pass> <local> <remote>
  ./ssh2 <host> <user> <pass>
  ./sftp <host> <user> <pass> <remote_file> <local_file>

Note: Libraries are installed to /workspace/install to avoid needing sudo

EOF

cat /workspace/.devcontainer/welcome.txt

if [ -d "/workspace/libssh2" ]; then
    echo "Found libssh2 directory. Running initial build..."
    build-libssh2
else
    echo ""
    echo "Note: libssh2 directory not found."
    echo "Please clone it to /workspace/libssh2 before building."
fi