#!/bin/bash

# NATO ASI - AI for Disaster Management
# Gradio App Launcher Script (Linux/Mac)

echo "================================================"
echo "NATO ASI - AI for Disaster Management"
echo "Interactive Gradio Application"
echo "================================================"
echo ""

# Check if Python is installed
if ! command -v python3 &> /dev/null; then
    echo "Error: Python 3 is not installed."
    echo "Please install Python 3.8+ from https://www.python.org/"
    exit 1
fi

echo "✓ Python found: $(python3 --version)"
echo ""

# Check if virtual environment exists
if [ ! -d "venv" ]; then
    echo "Creating virtual environment..."
    python3 -m venv venv
    echo "✓ Virtual environment created"
else
    echo "✓ Virtual environment found"
fi
echo ""

# Activate virtual environment
echo "Activating virtual environment..."
source venv/bin/activate
echo "✓ Virtual environment activated"
echo ""

# Install/update dependencies
echo "Installing dependencies..."
pip install -q --upgrade pip
pip install -q -r requirements.txt
echo "✓ Dependencies installed"
echo ""

# Launch the app
echo "================================================"
echo "Launching Gradio App..."
echo "================================================"
echo ""
echo "The app will open in your browser automatically."
echo "If not, navigate to: http://localhost:7860"
echo ""
echo "Press Ctrl+C to stop the server."
echo ""

python3 gradio_app.py
