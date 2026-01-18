# AI Model Comparison: UK Road Safety Data Analysis

This repository contains Jupyter notebooks analysing UK road safety data, created by different AI models to compare their data analysis capabilities. Each notebook tackles the same task using the same data sources, allowing for a direct comparison of approaches, code quality, visualisations, and insights.

## 📊 Notebooks

| Notebook | Model |
|----------|-------|
| `opus_4.5_uk_road_safety_analysis.ipynb` | Claude Opus 4.5 |
| `gemini_UK_Road_Safety_Analysis.ipynb` | Gemini |
| `codex_uk_road_safety_analysis.ipynb` | Codex |

## 🎯 Analysis Task

Each notebook was given the same prompt (see [notebook_task.md](notebook_task.md)) to analyse UK road safety data and answer:

1. When do severe accidents spike, and is it driven more by time of day or road type?
2. Which combinations of weather, light conditions, and road surface correlate with the highest severity?
3. Are older vehicles or certain vehicle types over-represented in severe accidents?
4. Do urban and rural areas show different severity patterns at the same speed limits?

## 🚀 Getting Started

### Prerequisites

- Python 3.10+
- pip

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/jackhorse1000/model_comparison_data_analysis.git
   cd model_comparison_data_analysis
   ```

2. **Create a virtual environment** (recommended)
   ```bash
   python -m venv .venv
   source .venv/bin/activate  # On Windows: .venv\Scripts\activate
   ```

3. **Install dependencies**
   ```bash
   pip install -r requirements.txt
   ```

4. **Download the data** (see below)

5. **Run the notebooks**
   ```bash
   jupyter notebook
   ```

## 📁 Data

The notebooks use the [UK Road Safety: Traffic Accidents and Vehicles](https://www.kaggle.com/datasets/tsiaras/uk-road-safety-accidents-and-vehicles) dataset from Kaggle.

### Option 1: Download Script (Requires Kaggle API)

If you have the [Kaggle CLI](https://github.com/Kaggle/kaggle-api) configured:

```bash
./download_data.sh
```

### Option 2: Manual Download

1. Go to [https://www.kaggle.com/datasets/tsiaras/uk-road-safety-accidents-and-vehicles](https://www.kaggle.com/datasets/tsiaras/uk-road-safety-accidents-and-vehicles)
2. Click **Download** (requires a free Kaggle account)
3. Extract the ZIP file
4. Place the following files in the `data/` folder:
   - `Accident_Information.csv`
   - `Vehicle_Information.csv`

### Data Structure

```
data/
├── Accident_Information.csv   # ~480k road accidents (2005-2017)
└── Vehicle_Information.csv    # ~1M vehicles involved in those accidents
```

## 📋 Requirements

See [requirements.txt](requirements.txt) for the full list. Key dependencies:
- pandas
- numpy
- plotly
- jupyter

## 📄 License

This project is for educational and comparison purposes.