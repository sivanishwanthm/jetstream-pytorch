#!/bin/bash

# This script generates a report of broken links in the repository.

lychee --format json --no-progress --exclude "\.git" . > lychee_report.json

echo "# Broken Links Report" > brokenlist.md
echo "" >> brokenlist.md

jq -r '.error_map | to_entries[] | .key as $file | .value[] | "### Broken URL: \(.url)\n\n**Error Type:** \(.status.text)\n\n**Found in:**\n- \($file)\n"' lychee_report.json >> brokenlist.md
