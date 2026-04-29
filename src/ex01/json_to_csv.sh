#!/bin/sh
jq -r -f filter.jq "$1" > hh.csv
