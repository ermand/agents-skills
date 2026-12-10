#!/bin/sh
# Refresh the vendored mattpocock/skills copies in skills/ from the global install.
# Run after `npx skills update`. Only skills already vendored here are synced.
set -e
cd "$(dirname "$0")/../skills"
for s in $(python3 -c "import json,os;print(' '.join(k for k,v in json.load(open(os.path.expanduser('~/.agents/.skill-lock.json')))['skills'].items() if v.get('source')=='mattpocock/skills'))"); do
  [ -d "$s" ] && rsync -a --delete ~/.agents/skills/"$s"/ "$s"/ && echo "synced $s"
done
