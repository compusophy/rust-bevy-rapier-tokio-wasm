use wasm_bindgen::prelude::*;

// This is like the "main" function for our WASM module
#[wasm_bindgen(start)]
pub fn main() {
    // When the WASM module is loaded, this runs
    web_sys::console::log_1(&"Rust WASM Math Module Loaded!".into());
}

// Simple add function that can be called from JavaScript
#[wasm_bindgen]
pub fn add(a: i32, b: i32) -> i32 {
    web_sys::console::log_1(&format!("Adding {} + {}", a, b).into());
    a + b
}

// Export a few more math functions for a complete demo
#[wasm_bindgen]
pub fn subtract(a: i32, b: i32) -> i32 {
    web_sys::console::log_1(&format!("Subtracting {} - {}", a, b).into());
    a - b
}

#[wasm_bindgen]
pub fn multiply(a: i32, b: i32) -> i32 {
    web_sys::console::log_1(&format!("Multiplying {} * {}", a, b).into());
    a * b
}

#[wasm_bindgen]
pub fn divide(a: i32, b: i32) -> Result<f64, String> {
    if b == 0 {
        Err("Cannot divide by zero!".to_string())
    } else {
        let result = a as f64 / b as f64;
        web_sys::console::log_1(&format!("Dividing {} / {}", a, b).into());
        Ok(result)
    }
}
