SYS 800 - Residential Solar Retrofit Decision Framework
Ariel Eskenazi

EXECUTION
Extract the complete model folder. In MATLAB, set Current Folder to
SYS800_SolarRetrofit (the folder containing main.m, data, and the four
+package folders). Keep the package names and data filenames unchanged.
Use a MATLAB release supporting parquetread and the functions used by
the model. The exact minimum release has not been established.

Run main in the MATLAB Command Window. For the paper's reference case,
enter the following when prompted:
  Home area: 1545 sq ft
  Existing PV: 4 kW
  Installation/interconnection year: 2014
  Maximum upfront budget: Inf
  Maximum added PV: 4 kW
  Maximum battery capacity: 20 kWh
  Efficiency feasible: 1
  Maximum daily load shift: 3 kWh
  Efficiency costs: press Enter for each representative estimate
  Load shifting costs: enter 0 for each of the three alternatives
  Preference profile: 2 (Balanced)

These are reference-case planning inputs, not interconnection approvals.
main executes the technical, lifecycle, decision and report figure scripts.

VERIFICATION AND MONTE CARLO ANALYSIS
After main completes, retain the MATLAB workspace and run:

  test_decision_analysis
  test_monte_carlo
  mcPilotN = 100;
  monte_carlo_pilot
  mcN = 1000;
  mcSeed = 800;
  monte_carlo_analysis

The independent pilot uses seed 801 and establishes fixed normalization
bounds. Production uses 1000 realizations and seed 800, and evaluates
financial, balanced and grid-independence preference profiles. The
production script defaults to 10 realizations for development if mcN is
not explicitly set; use 1000 to reproduce the paper. Do not clear the
workspace between these commands. Rerun the pilot if the model context
or distributions change. Production runtime depends on the computer.

EMPIRICAL VALIDATION
Run validate_single_year_4kW separately, after the above analysis or in
a separate MATLAB session. It clears the workspace and creates its own
validation_results folder containing comparison tables and figures.
The script requires the household utility and solar monitoring datasets.

MODEL LIMITATIONS
Outputs are comparative planning estimates, not verified future utility
bills or regulatory approvals. See the final report for assumptions,
verification results and limitations.

DATA PRIVACY
The SCE interval dataset (data/sce_observed_usage.csv) has had its
identifying metadata removed and filename changed. All detailed usage
records and timestamps are preserved unchanged. The solar monitoring
CSV contains no direct personal identifiers. Do not distribute original
utility exports with identifying metadata.
