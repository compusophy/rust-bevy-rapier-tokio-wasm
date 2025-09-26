@echo off
echo Building Rust WASM Math Demo...

REM Check if wasm-pack is installed
wasm-pack --version >nul 2>&1
if errorlevel 1 (
    echo wasm-pack is not installed. Installing...
    powershell -c "iwr https://rustwasm.github.io/wasm-pack/installer/init.sh -useb | iex"
)

REM Build the WASM package
echo Compiling Rust to WASM...
wasm-pack build --target web --out-dir pkg

REM Check if build was successful
if %errorlevel% equ 0 (
    echo ✅ Build successful!
    echo 📦 WASM files generated in pkg/ directory
    echo 🌐 You can now open index.html in your browser
) else (
    echo ❌ Build failed!
    exit /b 1
)
