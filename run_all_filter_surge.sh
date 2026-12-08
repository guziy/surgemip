#!/usr/bin/env bash

# compute tide=twl-surge from loadprogs outputs and plot

export PYTHONPATH=$(pwd)/src:${PYTHONPATH}

# each variable TWL or surge should be evaluated under separate EXP_ID
export EXP_ID=SURGEMIP_FLT_LOWFREQ_SURGE

set -e

echo "Checking if need to re-create files for surge_validation"
python -u src/loadprogs/tools/dat_filter.py data/loadprogs/SURGEMIP_SURGE \
                                            data/loadprogs/SURGEMIP_FLT_LOWFREQ_SURGE


log_file="surge_validation_${EXP_ID}.log"
echo "${EXP_ID} plotting logs in ${log_file}"
python -u src/surge_validation/experiments/surgemip/surge_flt_lowfreq.py >& ${log_file}

