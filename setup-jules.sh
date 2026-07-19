#!/bin/bash

echo "🤖 Setting up Google Jules for this project..."

# Check if Jules CLI is installed
if ! command -v jules &> /dev/null; then
    echo "📦 Installing Jules CLI..."
    npm install -g @google/jules
fi

# Login to Jules
echo "🔐 Please login to Jules..."
jules login

# Create a Jules configuration
cat > .julesconfig << 'JULES'
{
  "project": "prompt-builder",
  "framework": "preact",
  "buildTool": "vite",
  "language": "javascript",
  "autoFix": true,
  "reviewMode": "interactive"
}
JULES

echo "✅ Jules configured successfully!"
echo ""
echo "🚀 Quick Start:"
echo "  - npm run dev     # Start development server"
echo "  - npm run jules   # Start Jules session"
echo "  - jules remote new --repo . --session 'Your task'"
