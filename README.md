# Dear Data 100 — My App Usage

This project explores how my time spent on different apps changes from day to day.

Each observation records a date, an app name and its usage time in seconds, taken from my iPhone Screen Time. Only recorded apps are include and missing apps do not necessarily have zero usage.

The Processing sketch reads the CSV and turns every row into an `AppUse` object (see `AppUse.pde`). Each object stores its date, app, minutes and category, and draws itself as a circle:

- **Columns** are days
- **Circle area** shows minutes used
- **Colour** shows the type of app (social, entertainment, AI, food & shopping, money, other)
- **Hovering** over a circle shows the app, date and exact minutes

## How to run

Download the repository and open DearData100/DearData100.pde in Processing using Java mode. Keep app_usage.csv inside the sketch's data folder, then click Run.
