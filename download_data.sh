#!/bin/bash

# Download UK Road Safety data from Kaggle
# Requires: Kaggle CLI configured with API credentials
# See: https://github.com/Kaggle/kaggle-api#api-credentials

set -e

DATASET="tsiaras/uk-road-safety-accidents-and-vehicles"
DATA_DIR="data"

echo "🚗 UK Road Safety Data Downloader"
echo "=================================="

# Check if kaggle CLI is installed
if ! command -v kaggle &> /dev/null; then
    echo "❌ Kaggle CLI not found."
    echo ""
    echo "To install:"
    echo "  pip install kaggle"
    echo ""
    echo "Then configure your API credentials:"
    echo "  1. Go to https://www.kaggle.com/settings"
    echo "  2. Click 'Create New Token' under API"
    echo "  3. Save kaggle.json to ~/.kaggle/kaggle.json"
    echo "  4. Run: chmod 600 ~/.kaggle/kaggle.json"
    echo ""
    echo "Or download manually from:"
    echo "  https://www.kaggle.com/datasets/tsiaras/uk-road-safety-accidents-and-vehicles"
    exit 1
fi

# Create data directory if it doesn't exist
mkdir -p "$DATA_DIR"

echo "📥 Downloading dataset from Kaggle..."
kaggle datasets download -d "$DATASET" -p "$DATA_DIR" --unzip

# Check if expected files exist
if [[ -f "$DATA_DIR/Accident_Information.csv" && -f "$DATA_DIR/Vehicle_Information.csv" ]]; then
    echo ""
    echo "✅ Data downloaded successfully!"
    echo ""
    echo "Files in $DATA_DIR/:"
    ls -lh "$DATA_DIR"/*.csv
else
    echo "⚠️  Download completed but expected files not found."
    echo "Please check the $DATA_DIR folder."
fi
