#!/usr/bin/env bash

# compute tide=twl-surge from loadprogs outputs and plot

export PYTHONPATH=$(pwd)/src:${PYTHONPATH}

# each variable TWL or surge should be evaluated under separate EXP_ID
export EXP_ID=SURGEMIP_TIDES

set -e

echo "Checking if need to re-create tide files for surge_validation"
python -u src/loadprogs/tools/dat_sub.py data/loadprogs/SURGEMIP_TWL \
                                         data/loadprogs/SURGEMIP_SURGE \
                                         data/loadprogs/SURGEMIP_TIDES


log_file="surge_validation_${EXP_ID}.log"
echo "TIDES plotting logs in ${log_file}"
python -u src/surge_validation/experiments/surgemip/tide.py >& ${log_file}

