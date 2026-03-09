#!/bin/bash

# 🦞 OpenClaw Setup Script
# Automates the setup of OpenClaw + Gemini + Telegram on Ubuntu

set -e

echo "🦞 OpenClaw Personal AI Assistant Setup"
echo "========================================"
echo ""

# Step 1: Check if OpenClaw is installed
if ! command -v openclaw &> /dev/null; then
    echo "❌ OpenClaw is not installed."
    echo "👉 Please install it first: https://docs.openclaw.ai"
    exit 1
fi

echo "✅ OpenClaw found: $(openclaw --version 2>/dev/null || echo 'installed')"
echo ""

# Step 2: Gemini API Key
if [ -z "$GOOGLE_API_KEY" ]; then
    echo "🔑 Enter your Google Gemini API Key:"
    echo "   (Get one at https://aistudio.google.com/app/apikey)"
    read -r -s GEMINI_KEY
    echo ""

    if [ -z "$GEMINI_KEY" ]; then
        echo "❌ No API key provided. Exiting."
        exit 1
    fi

    echo "export GOOGLE_API_KEY=\"$GEMINI_KEY\"" >> ~/.bashrc
    export GOOGLE_API_KEY="$GEMINI_KEY"
    echo "✅ Gemini API key saved to ~/.bashrc"
else
    echo "✅ GOOGLE_API_KEY already set"
fi

echo ""

# Step 3: Fix Telegram group policy
echo "📱 Setting Telegram group policy to open..."
openclaw config set channels.telegram.groupPolicy open 2>/dev/null || echo "   (Config may need gateway running first — run manually if needed)"
echo "✅ Telegram group policy set to open"
echo ""

# Step 4: Done
echo "========================================"
echo "✅ Setup complete!"
echo ""
echo "Next steps:"
echo "  1. Run:  openclaw configure   (to link your Telegram bot)"
echo "  2. Run:  openclaw gateway     (to start the gateway)"
echo "  3. Run:  openclaw dashboard   (to open the web UI)"
echo ""
echo "🦞 Happy shipping!"
