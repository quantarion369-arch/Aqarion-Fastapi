# AQARION GAP Regression

## Purpose
Regression test for coloured directed graph canonicalization used in the AQARION history-encoding software investigation.

## Tested environment
- GAP 4.16.0
- Digraphs 1.16.0
- Android/Termux aarch64

Digraphs native module SHA256:
`d1d47e66273f63d668a99cfce09d3ffb87bdcd07d2f5628a61f2acc9fdc57685`

## Run
From the repository root:

    gap -q < scripts/gap/history_encoding_regression.g

Expected final marker: `REGRESSION_RESULT=PASS`

## Checks
1. Coloured graph isomorphism under relabelling.
2. Equality of coloured canonical representatives.
3. Distinction of a non-isomorphic coloured graph.
4. Isomorphism of a relabelled AQARION history encoding.
5. Equality of canonical representatives for that encoding.
6. Detection of a changed membership arc.
7. Detection of a changed stage colour.

## Evidence boundary
This is a finite software regression for the explicit test instances in the GAP source file. It does not prove the general AQARION history-encoding theorem, establish mathematical novelty, or provide formal verification.

Optional GAP package availability warnings may appear in this environment. They did not prevent this regression from passing.
