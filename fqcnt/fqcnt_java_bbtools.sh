#!/bin/bash
# BBTools FastqScan for biofast benchmark
# Requirements:
#   - Java 18+ required (for jdk.incubator.vector SIMD support)
#   - Java 25 recommended for optimal performance
# Setup:
#   git clone --depth=1 https://github.com/bbushnell/BBTools

BBTools/fastqscan.sh in="$1" 2>/dev/null | \
    awk '/^Records:/{r=$2} /^Bases:/{b=$2} /^Quals:/{q=$2} END{print r"\t"b"\t"q}'
