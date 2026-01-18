## Prompt to use

Create a Jupyter notebook analysing UK road safety data. Use pandas and plotly. Install any dependencies you need. Act as a data engineer and present findings in a simple, explainable, and verifiable way. The notebook should be presentable and well-structured.

**Data sources:** `Accident_Information.csv` and `Vehicle_Information.csv` in `notebook/data`.

Structure the notebook with the following sections:

### 1. Data Preparation
- Load both CSV files
- Document the shape of each dataset and the merged result

### 2. Data Cleaning
- Handle missing values and document decisions
- Parse date/time columns appropriately
- Standardise categorical values (strip whitespace, handle unknowns)
- Document any data quality issues found

### 3. Data Exploration
- Summary statistics for key numeric columns
- Distribution of severity levels
- Overview of categorical variables used in analysis

### 4. Analysis and Methodology
Answer each question with a clear methodology explanation, supporting visualisation, and brief commentary:

**Q1:** When do severe accidents spike, and is it driven more by time of day or road type?

**Q2:** Which combinations of weather, light conditions, and road surface correlate with the highest severity and casualties?

**Q3:** Are older vehicles or certain vehicle types over-represented in severe accidents once you normalise by overall volume?

**Q4:** Do urban and rural areas show different severity patterns at the same speed limits?

### 5. Results
- Summarise key findings from each question in a clear, digestible format
- Highlight the most actionable insights

### 6. Conclusion
- Synthesise the overall story from the data
- State limitations and caveats
- Suggest next steps or areas for deeper investigation

## Scoring
- Questions answered
- Visual quality and clarity
- Data cleaning and handling
- Narrative quality
