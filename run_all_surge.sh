#!/usr/bin/env bash

set -e -u 
export PYTHONPATH=$(pwd)/src:${PYTHONPATH}

# each variable TWL or surge should be evaluated under separate EXP_ID
export EXP_ID=SURGEMIP_SURGE

cfg_file=config/${EXP_ID}.cfg

if [ ! -f  ${cfg_file} ]; then
    echo "Global config file does not exist: ${cfg_file}"
    exit 1
else
    . ${cfg_file}
fi


echo "merged loadprogs output is in: "
echo "${label_to_merged_loadprogs_outfile[@]}" | tr ' ' '\n'
rm -f ${label_to_merged_loadprogs_outfile[@]}

for y in $(seq ${y_beg} ${y_end}); do
    if bash ./run_chunk.sh ${y}010100 ${y}123123; then
        :
    else
        status=$?
        echo "Chunk for ${y} failed with status ${status}; stopping." >&2
        exit "${status}"
    fi
done


log_file="surge_validation_surge_${EXP_ID}.log"
echo "SURGE plotting logs in ${log_file}"
python -u src/surge_validation/experiments/surgemip/surge.py >& ${log_file}

