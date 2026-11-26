<p align="center">
  <img src="image/nba-horizontal-transparent.png" alt="NBA logo" width="230">
</p>

# NBA Data Warehouse

A SQL Server data warehouse for analyzing NBA game results and team performance. The project turns historical game records into a dimensional model, an SSAS cube, and interactive reports for comparing teams, seasons, and home and away results. It also includes a notebook that analyzes completed games and evaluates a model for predicting winners before tip-off.

## Data and warehouse design

The source is Wyatt Walsh's [NBA Basketball Database](https://www.kaggle.com/datasets/wyattowalsh/basketball). The [processed snapshot](dataset/processed/) spans the 1946–47 to 2022–23 seasons and contains 63,703 games involving the 30 franchises in the team dimension. Coverage varies by season and statistic.

[![Star schema showing the team-game fact table, five dimensions, and player-game bridge](latex/nba-report-prism-final/images/ssis/fig077.jpg)](image/schema.pdf)

The central fact table, `fact_team_game`, has **one row per team per game**, giving 127,406 rows. A game contributes one home row and one away row, so counting fact rows gives team appearances. Use the cube's `Unique Games` measure to count distinct games.

| Warehouse component | Purpose |
| --- | --- |
| `fact_team_game` | Game results, points, point differential, shooting, rebounds, assists, and turnovers at team-game grain |
| `dim_date`, `dim_season` | Calendar periods, seasons, and season types |
| `dim_team`, `dim_arena` | Teams, opponents, conferences, divisions, and available arena information |
| `dim_player`, `player_game` | Player profiles and player appearances observed in the source play-by-play data |

Arena assignments use available team metadata. Player appearances depend on play-by-play coverage.

## OLAP and reporting

The `NBA DW` cube supports analysis by time, season, team, opponent, arena, and player attributes. The [15 MDX queries](src/mdx/) cover tasks such as ranking teams by win rate, comparing scoring across seasons, and analyzing rivalry results. The cube can also be explored in SSAS Browser and Excel PivotTables.

| Power BI report | Question |
| --- | --- |
| [Win Rate Rankings](power_bi/report1.pbix) | Which teams had the highest win rates in the 2022–23 regular season? |
| [Home vs. Away Scoring](power_bi/report2.pbix) | How did average scoring differ between home and away games for each team? |
| [Conference and Division Totals](power_bi/report3.pbix) | How did points, wins, and team appearances add up across conferences and divisions in the 2021–22 and 2022–23 regular seasons? |

The [report source](latex/nba-report-prism-final/) also documents three Looker Studio reports built from a warehouse export loaded into Google Sheets.

## Data mining

The [modeling notebook](src/notebooks/data_mining_new_models.ipynb) evaluates two post-game analysis tasks and one pre-game prediction task.

| Task | Model | Held-out result |
| --- | --- | --- |
| Classify the winner from completed-game statistics | Logistic Regression | 91.11% accuracy |
| Estimate point differential from completed-game statistics | LightGBM Regressor | 3.41 points MAE |
| Predict the winner using each team's previous 10 games and pre-game context | LSTM (PyTorch) | 60.48% accuracy vs. 56.57% for always picking the home team on the same chronological test split |

## Run locally

The warehouse and cube projects require SQL Server Database Engine, SQL Server Analysis Services in **Multidimensional** mode, and Visual Studio with the Integration Services and Analysis Services project extensions. Use Power BI Desktop to open the report files.

1. Clone the repository.

   ```bash
   git clone https://github.com/nguyenanfms/NBA_DW.git
   cd NBA_DW
   ```

2. Run [`create_dw_tables.sql`](src/sql/create_dw_tables.sql) on a development SQL Server instance to create the `NBA_DW` database and its tables. **This script drops and recreates the project's existing warehouse tables.**
3. Open the [SSIS solution](nba_datawarehouse_ssis/nba_datawarehouse_ssis.sln). Update the OLE DB connection and the four Flat File connections in [`Package.dtsx`](nba_datawarehouse_ssis/Package.dtsx) to point to your SQL Server instance and local `dataset/processed/` directory. Run the package and use [`check_dw_data.sql`](src/sql/check_dw_data.sql) to check the load.
4. Open the [SSAS project](nba_datawarehouse_ssas/nba_datawarehouse_ssas.dwproj). Update the warehouse data source and the deployment target, then deploy and process the cube. Run [`Q00_test_cube.mdx`](src/mdx/Q00_test_cube.mdx) to verify the connection.
5. Open a Power BI report and point its data source at your deployed cube before refreshing. To reproduce the modeling experiments, open the notebook in Jupyter with pandas, NumPy, matplotlib, seaborn, scikit-learn, LightGBM, and PyTorch, and run it with the bundled processed data.

To rebuild the processed CSVs, extract the raw Kaggle CSVs into `dataset/raw/csv/` and run the [preprocessing notebook](src/notebooks/nba_data_merging%2Bpreprocessing.ipynb).

## Credits

Created for IS217, Data Warehousing and OLAP, at the University of Information Technology, VNU-HCM. Data is credited to the [NBA Basketball Database](https://www.kaggle.com/datasets/wyattowalsh/basketball). The NBA logo identifies the league covered by this academic project. The schema illustration was exported from dbdiagram.io.
