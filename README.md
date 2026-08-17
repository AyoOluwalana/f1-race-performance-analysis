# F1 Race Performance Analysis

## Project Overview

This project analyzes Formula 1 race performance from 2007 to 2026 to understand driver and constructor performance 
across different eras of the sport.

The analysis covers historical race results, qualifying performance, starting grid changes, driver and constructor 
statistics, championship progression and comparisons between the 2025 and 2026 seasons.

The project also focuses on the current 2026 season by analyzing race and sprint results, championship standings, 
points progression and race-by-race constructor performance. Simple points projections and Monte Carlo simulations 
are used to explore possible outcomes for the remainder of the 2026 championship.

The final results are presented through an interactive Power BI dashboard designed to make the analysis easier to 
explore and compare.

## Dataset

The Formula 1 data used in this project was obtained from Kaggle and is based on the Egrast Formula 1 database.

The analysis covers Formula 1 races from 2007 to 2026. The year 2007 was chosen as the starting point because it 
provides a consistent modern-era period that includes Lewis Hamilton's full Formula 1 career, multiple regulation 
changes and several major periods of team dominance.

The dataset includes information about:
- Race schedules and dates
- Drivers and constructors
- Race results and finishing positions
- Starting grid positions
- Championship points
- Race status and retirements
- Lap times and fastest laps
- Qualifying results
- Sprint race results

The 2026 season is treated as an ongoing season, with only completed races included in the current-season performance
analysis.

## Data Limitation

The Kaggle dataset may not always reflect the latest official championship standings because some post-race 
penalties can be applied after the original race results are recorded.

This means that some 2026 points in the dataset may differ from the official Formula 1 championship standings until 
the source data is corrected.

Therefore, the 2026 analysis and projections should be interpreted as being based on the available dataset rather than 
as an official championship record.

## Tools Used

- Python
- Pandas
- NumPy
- Matplotlib
- Jupyter Notebook
- SQLite
- SQL
- Power BI
- PowerPoint
- Git & GitHub

## Project Questions
The project focuses on the following questions:

### A. Historical Performance
1. How have drivers and constructors performed from 2007 to 2026? 
2. Which drivers have achieved the most wins, podiums, points and top-10 finishes? 
3. Which constructors have been the most successful during the modern F1 period? 
4. How much do drivers typically gain or lose positions between their starting grid and final race position? 
5. How does qualifying performance relate to final race performance?

### B. 2025 vs 2026
1. How does the current 2026 season compare with the completed 2025 season? 
2. Which drivers have improved or declined compared with 2025? 
3. Which constructors have improved their performance? 
4. How do current 2026 points compare with previous-season performance?

### C. 2026 Championship
1. How are the drivers and constructors performing throughout the 2026 season? 
2. How has the championship changed after each race? 
3. Which drivers and constructors have scored the most points? 
4. Which drivers have achieved the most wins and podiums? 
5. What does a simple points-based projection suggest for the final championship standings?

### D. Championship Simulation

1. How does the projected championship change when previous-season performance is included? 
2. How does adding random bad-race uncertainty affect championship probabilities? 
3. How consistent are the results across different Monte Carlo simulation approaches?

## Analysis Steps
1. Loaded and inspected the Formula 1 datasets. 
2. Checked data types, missing values and relationship between the main tables. 
3. Filtered the historical dataset to the 2007 - 2026 period. 
4. Joined race, driver, constructor and status information to create cleaned race-result data. 
5. Created a cleaned qualifying dataset and compared qualifying positions with final race positions. 
6. Calculated driver and constructor performance summaries including races, points, wins, podiums, top-10 finishes and average finishing position. 
7. Analyzed changes between starting grid positions and final race position. 
8. Separated the 2025 and 2026 seasons for detailed season-level analysis. 
9. Analyzed 2026 race and sprint results separately. 
10. Created 2026 driver and constructor summaries. 
11. Analyzed race winners, podium finishes and top-10 performance. 
12. Calculated driver and constructor championship points progression across the 2026 season. 
13. Created race-by-race constructor performance tables. 
14. Compared 2025 full-season performance with 2026 performance so far. 
15. Created a baseline projection for possible 2026 final points. 
16. Built multiple Monte Carlo simulations to estimate possible championship outcomes. 
17. Combined simulation results to compare different prediction approaches. 
18. Exported selected datasets into a dashboard-ready folder. 
19. Built an interactive Power BI dashboard to present the results.

## 2026 Championship Projection

A simple baseline projection was created using the current points-scoring rate and the full 22-race calendar.

This provides a straightforward reference for how the championship could develop if current scoring rates continued.

This projection is not intended to be a precise prediction because Formula 1 performance can change significantly due
to car development, reliability, circuit characteristics, strategy, weather, penalties, incidents and changes in driver 
or constructor form.

### Monte Carlo Simulation
Three approaches were explored during the project.

The first simulation uses each driver's 2026 race-point history to randomly simulate the remaining races.

The second simulation combines 2025 and 2026 results, giving greater weight to current-season performance.

The third simulation adds random bad-race uncertainty (0.12) to represent possible poor results caused by incidents, 
problems, penalties or other race disruptions.

Each simulations run 10,000 possible version of the remaining season and records which driver becomes champion in each 
simulated season.

The simulation results are converted into championship probability percentages.

The simulations are intended as experimental models rather than definitive predictions. They do not fully account for 
factors such as future car upgrades, circuit-specific performance, team development, driver development, strategy or 
actual future race events.

## Dashboard
The final analysis is presented through an interactive Power BI dashboard.

The dashboard combines historical and current-season analysis with interactive filters for drivers, 
constructors and races.

### A. Season Overview
The season overview presents the current 2026 championship situation, including:
- Championship leader
- Championship points
- Wins, podiums and top-10 finishes
- Completed races
- Driver championship points
- Constructor championship points
- Driver points progression
- Constructor points progression

### B. ...


## Key Insights
- The 2007-2026 analysis provides a long-term view of driver and constructor performance across several major Formula 1 
eras.
- Lewis Hamilton has one of the strongest overall records across the period, particularly in wins, podiums, points and 
top-10 finishes
- The historical constructor analysis highlights the dominance of teams such as Ferrari, Mercedes, Red Bull and McLaren 
across different periods.
- The grid-to-finish analysis shows that starting position does not always determine final race position. 
Drivers can gain or lose several positions because of race pace, strategy, incidents, reliability and the performance 
of other drivers.
- The 2026 season analysis shows strong early-season performance from Mercedes, with Ferrari, McLaren and Red Bull 
also competing near the front of the championship.
- The current 2026 championship leader has built a significant points advantage during the opening part of the season, 
which is reflected in both the baseline projection and Monte Carlo simulations.
- The weighted Monte Carlo simulations continue to favour the current championship leader, while adding bad-race 
uncertainty slightly reduces the certainty of the prediction.
- The simulation results demonstrate how different assumptions can produce different championship probabilities, 
showing why a single prediction should not be treated as a guaranteed outcome.


## Project Files
- `data/` -  raw and processed Formula 1 datasets used throughout the analysis
- `notebooks/01_data_inventory.ipynb` - original data inventory and exploratory analysis
- `notebooks/02_data_inventory.ipynb` - updated notebook containing the main data preparation, analysis, 
projections and simulation work
- `data/processed_v2` - improved, cleaned and processed datasets generated during analysis (`02_data_inventory.ipynb`)
- `outputs/dashboard_exports_v2` - improved selected dashboard-ready datasets exported for Power BI 
(`02_data_inventory.ipynb`)
- `outputs` - Power BI dashboard files and related outputs
- `charts/season_overview_2026.png` - screenshot of the completed season overview dashboard
- `README.md` - project documentation