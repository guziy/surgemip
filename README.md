# Introduction

Validation of surge models in the SurgeMIP project.

# Cloning the repository

```bash
git clone git@github.com:eccc-storm-surge/surgemip.git --recurse-submodules
```

# Details 

* Period of interest 2013 - 2018
* Score yearly, a year is defined from January to December
* Analysis results available here: https://hpfx.collab.science.gc.ca/~olh001/verification/surgemip_v002/
* Report summarizing the results (patterns, correlations and anomalies): https://hpfx.collab.science.gc.ca/~olh001/verification/surgemip_v002/SurgeMIP_results_analysis_2013-2018-copilot.odt
* Raw observation, model and pre-processed values (including intermediate matches) can be found at: https://hpfx.collab.science.gc.ca/~olh001/verification/surgemip_v002/data/


# Input data

## Models

Hourly model data are stored as NetCDF files in `data/model/clean/hourly/netcdf/<MODEL>/<variable>/`,
where `twl` is total water level and `ssgh` is storm surge. The station list is defined by
`data/model/SurgeMIP_stnlist.nc`. For most score plots the station order does not matter; plots
with station index on the x axis use the order defined in `config/sorted_GESLA.csv`.

*   GDSPS (ECCC), ERA5 reanalysis

    ```
    data/model/clean/hourly/netcdf/GDSPS_ECCC/twl/
    ```

*   ADCIRC (ANL), barotropic

    ```
    data/model/clean/hourly/netcdf/UND_ANL_GlobalADCIRC_barotropic/twl/
    ```

*   Google 50 km

    ```
    data/model/clean/hourly/netcdf/GOOGLE-50km/twl/google_50_km.nc
    ```

*   GTSM

    ```
    data/model/clean/hourly/netcdf/GTSM/twl/
    ```

*   IHCantabria ERA5 (surge)

    ```
    data/model/clean/hourly/netcdf/IHCantabria_ERA5_Reanalysis_GOS-Global/ssgh/
    ```

### Daily maxima

*   JRC

    ```
    data/model/daily_max/JRC_dailyMaxSurgeLevel
    ```

    JRC is the only model not provided as NetCDF.

    Note: to do plots for daily maxima we re-use outputs from loadprogs at hourly frequencies.

## Derived experiments: tides and filtered surge

Both are computed from the loadprogs station matches (observations and models) and evaluated
in separate experiments with their own `EXP_ID`.

*   Tides (`run_all_tides.sh`, `EXP_ID=SURGEMIP_TIDES`)

    Tide is estimated as TWL minus surge, applied to both observations and models:
    `SURGEMIP_TWL_from_CDF - SURGEMIP_SURGE`, computed by `loadprogs/tools/dat_sub.py`.

    ```
    data/loadprogs/SURGEMIP_TIDES
    ```

*   Filtered surge (`run_all_filter_surge.sh`, `EXP_ID=SURGEMIP_FLT_LOWFREQ_SURGE`)

    Hourly surge (`SURGEMIP_SURGE`) is filtered with `loadprogs/tools/dat_filter.py`: a 3rd-order
    Butterworth high-pass filter applied forward and backward (zero phase), with a cutoff period of
    15 days (`butter(3, 2 / (24 * 15), 'high')`). Slow variations (periods longer than about
    15 days) are removed, and gaps are filled with the series mean before filtering.
    Some models can be excluded with `--exclude '<glob>'` (e.g. `'*CFSv2*'`).

    ```
    data/loadprogs/SURGEMIP_FLT_LOWFREQ_SURGE
    ```

## Observations

*   GESLA3

    ```
    data/GESLA3
    ```
