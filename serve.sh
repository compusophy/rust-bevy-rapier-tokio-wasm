#!/bin/bash
echo "Starting local HTTP server on port 8080..."
echo "Open http://localhost:8080 in your browser"
echo "Press Ctrl+C to stop the server"
python3 -m http.server 8080
