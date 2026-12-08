"""Convert the SurgeMIP station list CSV into a NetCDF file with a `node` dimension."""

import argparse
from pathlib import Path

import pandas as pd
import xarray as xr

DEFAULT_CSV = Path(
    "data/model/raw/GESLA_1hr_Argonne_CFSv2_Reanalysis/twl/SurgeMIP_stnlist.csv"
)
DEFAULT_OUT = Path("data/model/SurgeMIP_stnlist.nc")

NUMERIC_COLUMNS = [
    "latitude",
    "longitude",
    "number_of_years",
    "time_zone_hours",
    "null_value",
    "data_completeness_2013_2018",
]


def create_station_list_cdf(csv_path: Path, out_path: Path) -> xr.Dataset:
    df = pd.read_csv(csv_path, dtype=str, keep_default_na=False)
    cols = [
        c.strip().lower().replace("/", "_").replace(" ", "_").replace("(", "").replace(")", "")
        for c in df.columns
    ]
    cols[0] = "station_id"
    # The source header merges two names ("... QUALITY" + "DATA COMPLETENESS ...")
    # and lacks a name for the last column, so rename the last two explicitly.
    cols[-2] = "overall_record_quality"
    cols[-1] = "data_completeness_2013_2018"
    df.columns = cols

    for c in NUMERIC_COLUMNS:
        df[c] = pd.to_numeric(df[c], errors="coerce")

    df.index.name = "node"
    ds = xr.Dataset.from_dataframe(df).drop_vars("node")
    ds.to_netcdf(out_path)
    return ds


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--csv", type=Path, default=DEFAULT_CSV)
    parser.add_argument("--out", type=Path, default=DEFAULT_OUT)
    args = parser.parse_args()
    ds = create_station_list_cdf(args.csv, args.out)
    print(f"Wrote {args.out} ({ds.sizes['node']} stations)")


if __name__ == "__main__":
    main()
