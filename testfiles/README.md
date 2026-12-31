# Test files

The Goslin implementations run their tests against these files. A grammar change should come with new rows in the file for that grammar. The column "Used by" shows which implementations read the file in their tests (checked in pygoslin, jgoslin and cppgoslin).

| File | Grammar or test | Format | Used by |
|---|---|---|---|
| `shorthand-test.csv` | Shorthand2020 | one row per lipid: the name on each structural level, from the most specific down to the species, then the sum formula | pygoslin, jgoslin, cppgoslin |
| `goslin-test.csv` | Goslin | one name per line | pygoslin, jgoslin, cppgoslin |
| `lipid-maps-test.csv` | LipidMaps | LIPID MAPS name, expected shorthand name | pygoslin, jgoslin, cppgoslin |
| `swiss-lipids-test.csv` | SwissLipids | one name per line | pygoslin, jgoslin, cppgoslin |
| `hmdb-test.csv` | HMDB | one name per line | pygoslin, jgoslin, cppgoslin |
| `fatty-acids-test.csv` | FattyAcids | LIPID MAPS id, systematic name, sum formula, expected shorthand name | pygoslin, jgoslin, cppgoslin |
| `formulas-lipid-maps.csv` | sum formulas | LIPID MAPS name, expected sum formula | pygoslin, jgoslin, cppgoslin |
| `formulas-swiss-lipids.csv` | sum formulas | SwissLipids name, expected sum formula | pygoslin, jgoslin, cppgoslin |
| `lipid-masses.csv` | masses | Skyline-style transition list: class, name, formula, adduct, m/z, charge | pygoslin, jgoslin, cppgoslin |
| `lipidnames.csv` | all parsers | the name to parse in the first column; lines starting with `#` are comments | pygoslin, cppgoslin |
| `lipidnames.txt` | all parsers | one name per line | cppgoslin |
| `swisslipids-names-only.tsv` | SwissLipids | one name per line | cppgoslin |
| `goslin-short.csv` | Goslin | one name per line; despite its name, a longer list (about 10,000 names) than `goslin-test.csv` | – |
| `hmdb-parsed-test.csv`, `hmdb-parsed-error-test.csv`, `hmdb-unparsed-test.csv` | HMDB | one name per line; HMDB names from 2020, split by the result of an earlier parse | – |
| `lipidnames-invalid.txt`, `lipidnames-invalid-01.txt` | all parsers | invalid names, one per line | – |
| `lipidmaps-names-Feb-10-2020.tsv` | source data | export of the [LIPID MAPS Structure Database (LMSD)](https://www.lipidmaps.org/databases/lmsd/overview) of 10 February 2020: id, name, systematic name, abbreviation, category, main and sub class. About half of the rows have no abbreviation. | – |
| `swisslipids-names-Feb-10-2020.tsv` | source data | export of the [SwissLipids](https://www.swisslipids.org) lipids table of 10 February 2020: id, level, name, abbreviation and synonyms | – |

Files marked "–" are not read by the tests of pygoslin, jgoslin or cppgoslin; they serve as reference data or for manual checks.

## Order of the chains on molecular species level

On molecular species level, the positions of the chains are not known (separator `_`), so the order of the chains has no meaning. `PC 18:1/16:0` and `PC 16:0/18:1` therefore have the same molecular species name, `PC 16:0_18:1`. The expected names in `shorthand-test.csv` and `lipid-maps-test.csv` follow these rules, which the implementations should apply when they write a name on this level:

1. Chains bound as ethers come before acyl chains: first plasmanyl (`O-`), then plasmenyl (`P-`), then acyl chains.
2. Chains of the same kind are ordered by their number of C-atoms, then by their number of double bonds, as in [Liebisch et al. (2020)](https://doi.org/10.1194/jlr.S120001025). Both numbers are the ones written on this level.
3. If both are equal, the chain with the lower mass comes first, for example `PC 18:1_18:1;O`.

The order stays as it is where it has a meaning:

- **Lipids other than glycerolipids and glycerophospholipids:** for example, the long-chain base of a sphingolipid comes first (`Cer 18:1;O2/16:0`), and so does the alcohol of a wax ester (`WE 18:0_16:0`) or the amine of an N-acyl amine (`NA 18:0_16:0`).
- **Chains that are part of the head group**, for example `PE-N(FA 8:0) 18:0_30:5`.
- **`NAPE` and `PS-NAc`:** the last chain is bound to the nitrogen.
- **Triacylglycerols with only one known chain:** the known chain comes before the sum of the other two, for example `TG 16:0_32:1`.

Names on the sn-position level and the more specific levels keep the order of the positions. See [#90](https://github.com/lifs-tools/goslin/issues/90) for the background and for the state of the implementations.

The file `../examplelists/swisslipids-names-only.tsv` is a copy of `swisslipids-names-only.tsv`, used by the cppgoslin example program `examples/swiss_lipids_statistics.cpp`.
