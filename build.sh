#!/bin/bash

echo "Building Rust WASM Math Demo..."

# Check if wasm-pack is installed
if ! command -v wasm-pack &> /dev/null; then
    echo "wasm-pack is not installed. Installing..."
    curl https://rustwasm.github.io/wasm-pack/installer/init.sh -sSf | sh
fi

# Build the WASM package
echo "Compiling Rust to WASM..."
wasm-pack build --target web --out-dir pkg

# Check if build was successful
if [ $? -eq 0 ]; then
    echo "✅ Build successful!"
    echo "📦 WASM files generated in pkg/ directory"
    echo "🌐 You can now open index.html in your browser"
else
    echo "❌ Build failed!"
    exit 1
fi
