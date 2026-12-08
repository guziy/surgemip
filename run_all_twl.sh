#!/usr/bin/env bash

export PYTHONPATH=$(pwd)/src:${PYTHONPATH}

# each variable TWL or surge should be evaluated under separate EXP_ID
export EXP_ID=SURGEMIP_TWL_from_CDF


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


log_file="surge_validation_twl_${EXP_ID}.log"
echo "TWL plotting logs in ${log_file}"
python -u src/surge_validation/experiments/surgemip/twl.py >& ${log_file}

