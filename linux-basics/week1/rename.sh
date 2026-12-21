#!/bin/bash
cd ~/test-rename || exit 1
for f in *.txt; do
	mv "$f" "old_$f"
done
ls
