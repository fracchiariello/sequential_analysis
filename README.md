# Learning Temporal Properties from Event Logs via Sequential Analysis

Experimental material for the paper by Francesco Chiariello, presented at TIME 2024
([doi:10.4230/LIPIcs.TIME.2024.14](https://doi.org/10.4230/LIPIcs.TIME.2024.14)).

The approach decides whether to accept or reject a temporal formula for a noisy event log
using the Sequential Probability Ratio Test (SPRT). The number of defects of a trace with
respect to a formula is the cost of aligning the trace with it, computed with an AI planner.

## Constraints

The experiments use the alphabet {a, b, c, d, e} and five Declare constraints:

| Constraint | LTL on process traces |
|---|---|
| ExclusiveChoice(c, d) | `F(c\|d) & !(F(c)&F(d))` |
| Response(a, c) | `G(a -> F(c))` |
| RespondedExistence(a, e) | `F(a) -> F(e)` |
| Precedence(e, a) | `(!a U e) \| G(!a)` |
| AlternateResponse(b, c) | `G(b -> X(!b U c))` |

## Contents

| File | Description |
|---|---|
| `model.decl`, `model.txt` | The model as Declare constraints and as formulae |
| `log.xes` | Synthetic log of 100 traces (50 positive, 50 negative) of length 6 to 15 |
| `Log Generation/` | Answer Set Programming (ASP) encodings and notebooks that generate the log |
| `Untitled.ipynb` | Computes the alignment cost of each trace for each constraint |
| `graphs.ipynb` | Plots the cumulative alignment costs against the SPRT thresholds |
| `original_formulae.png` | Cumulative costs for the five constraints above |
| `new_formulae.png` | Cumulative costs for a second set of formulae |

## Requirements

- Python with Jupyter and Matplotlib
- [clingo](https://potassco.org/clingo/) on the path (the log was generated with version 5.7.1)
- To compute alignments: a trace alignment tool as `tracealigner.sif` and
  [Fast Downward](https://www.fast-downward.org/) as `fast-downward.sif`, both in the root
  folder (neither is included)

## Usage

1. **Generate traces.** In `Log Generation/`, run `generate_log.ipynb` to write `pos.txt`
   and `neg.txt`, then `lp2traces+traces2xes.ipynb` to merge them into `log.xes`. Traces are
   shuffled without a fixed seed, so their order differs between runs.
2. **Compute alignment costs.** Run `Untitled.ipynb`. It expects the files `Formula_1.txt`
   to `Formula_5.txt`, one per constraint, which are not included; the formulae are listed
   in `model.txt`.
3. **Plot.** Run `graphs.ipynb`. The costs of the negative traces are written directly in the
   notebook. It derives the thresholds from `alpha`, `beta`, `p0` and `p1`, so with the
   values provided its plot differs from the figures above.

## Citation

```bibtex
@inproceedings{DBLP:conf/time/Chiariello24,
  author    = {Francesco Chiariello},
  title     = {Learning Temporal Properties from Event Logs via Sequential Analysis},
  booktitle = {TIME},
  series    = {LIPIcs},
  volume    = {318},
  pages     = {14:1--14:14},
  publisher = {Schloss Dagstuhl - Leibniz-Zentrum f{\"{u}}r Informatik},
  year      = {2024}
}
```
