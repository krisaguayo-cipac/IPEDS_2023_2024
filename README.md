# IPEDS Awards by State and Award Level (2023-2024)

**Question:** What are the characteristics of degrees and certificates awarded by state, and how do they distribute across racial and gender categories?

**Site:** https://krisaguayo-cipac.github.io/IPEDS_2023_2024/

## Data

IPEDS (Integrated Postsecondary Education Data System), 2023-2024.

| File | Used for |
|---|---|
| `data/raw/C2024A/c2024_a_rv.csv` | Completions by program, award level, race/ethnicity, and gender (revised release) |
| `data/raw/C2024A/c2024_a_key/` | Labels for coded values |
| `data/raw/hd2024/hd2024.csv` | Institution names and states |
| `data/raw/Related Data/cip_series_2020.csv` | Program family titles |
| `data/clean/IPEDS_c2024a_clean.csv` | Joined, labeled table used by the notebook |

Other files in `data/raw/` are not read by the SQL script or notebook.

## Repository layout

| Path | Contents |
|---|---|
| `SQL Scripts/` | DuckDB query that joins and labels the raw files |
| `IPEDS_c2024a.ipynb` | Analysis and charts in Python (pandas, Matplotlib) |
| `Charts/` | Exported chart images |
| `_charts/`, `_layouts/`, `assets/`, `index.md`, `_config.yml` | Jekyll site |

## Reproducing the analysis

1. Clone the repository.
2. In `SQL Scripts/IPEDS_c2024a_clean.sql`, change the file paths to match your computer.
3. Run the query in DuckDB and export the result to `data/clean/IPEDS_c2024a_clean.csv`. The script does not export the file itself.
4. In `IPEDS_c2024a.ipynb`, change the CSV path, then run the notebook.

## Reading the numbers

- Counts are awards, not students.
- The clean table includes both first and second majors, and the notebook's totals add them together.
- Rows without a detailed program code (no decimal point in `CIPCODE`) are filtered out.
- State comparisons are raw counts, not adjusted for population.