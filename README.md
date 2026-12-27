# CFUF

CFUF is a fast interpreter for the Functional Unification Formalism (FUF), the language used to write the SURGE grammar of English and the HUGG grammar of Hebrew. Given a description of what a sentence should mean, it unifies that description with a grammar and produces the sentence.

Mark Kharitonov wrote CFUF in C++ for an M.Sc. thesis at Ben-Gurion University (1999), advised by Michael Elhadad. It is embedded in SCM, Aubrey Jaffer's Scheme interpreter. The original Lisp implementation of FUF is at [melhadad/fuf](https://github.com/melhadad/fuf), and is described on the [FUF and SURGE page](https://bgunlp.github.io/fuf/).

- **[Demo and explanations](https://bgunlp.github.io/cfuf/)**
- **[The thesis](https://bgunlp.github.io/theses/mark-kharitonov-msc-1999.pdf)**: *CFUF: A Fast Interpreter for the Functional Unification Formalism*

## Branches

| Branch | Content |
|---|---|
| `main` | The 2026 version, which builds on current 64-bit macOS and Linux |
| `original` | The sources as distributed in March 2008 |

[Compare the two](https://github.com/melhadad/cfuf/compare/original...main) to see every change; [PORTING.md](PORTING.md) explains them. One file, `src/front-end/lisp/lisp.h`, is missing from both branches because it is a proprietary Franz Inc. header. Only the old Allegro Common Lisp front end used it.

## Build and run

You need a C and C++ compiler, `make`, readline and curses. On Debian or Ubuntu: `apt install g++ make libreadline-dev libncurses-dev`.

```sh
git clone https://github.com/melhadad/cfuf.git
cd cfuf
make -f build.mk -j8
./run_tests.sh        # 14 test suites
./run_cfuf.sh         # interactive prompt
```

To generate the SURGE test sentences, enter this at the prompt:

```scheme
(chdir *surge-path*)
(load "surge.scm")
(load-grammar *surge-info* 'code 'inputs 'linearizer 'compile)
(test :item 't2)      ; John gives a blue book to Mary.
(test)                ; all 439
```

Set the environment variable `CFUF_SEED` to a number to vary the grammar's random choices. The functions available from Scheme are listed in [doc/builtins.txt](doc/builtins.txt).

## Speed compared with Lisp FUF on SBCL

CFUF is typically 4 to 6 times faster than today's Lisp FUF on the same inputs. It is slower on a few Hebrew inputs that make it backtrack heavily.

Average time to unify one input, in milliseconds:

| Grammar | Inputs | SBCL mean | CFUF mean | SBCL median | CFUF median | Typical speedup |
|---|--:|--:|--:|--:|--:|--:|
| SURGE, same 1999 grammar on both | 356 | 4.08 | 0.74 | 2.53 | 0.70 | 4.2× |
| SURGE 2.2, current grammar on SBCL | 356 | 5.57 | 0.74 | 3.12 | 0.70 | 5.7× |
| HUGG (Hebrew) | 74 | 1.08 | **1.73** | 0.93 | 0.20 | 5.4× |

"Typical speedup" is the median of the per-input ratios. For HUGG, CFUF is faster on 66 of the 74 inputs, but six of them (h35, h82, h83, h121, h123 and h124) visit 7,800 to 37,000 branches and take up to 28 ms, against about 2 ms on SBCL. CFUF processes constituents in a different order from Lisp FUF, and on these inputs its order works out badly. Without those six, CFUF takes a quarter of SBCL's total time.

Some individual inputs:

| Input | Sentence | SBCL, SURGE 2.2 | SBCL, 1999 grammar | CFUF |
|---|---|--:|--:|--:|
| t1 | This car is expensive. | 2.6 | 2.2 | 0.5 |
| t2 | John gives a blue book to Mary. | 3.8 | 2.8 | 1.0 |
| t40 | He does it because he likes you. | 7.1 | 4.7 | 1.4 |
| t420 | The bear, whose leg is heavy and whose claws are sharp, is big. | 81.6 | 17.8 | 2.2 |
| t423 | The recipe has 3 steps: … | 83.8 | 16.8 | 2.5 |

In the thesis, t423 took 57.5 s in Lisp FUF on Allegro CL, 12.8 s on GNU CL and 0.38 s in CFUF. The gap has narrowed from about 150 or 34 times to about 7 times with the 1999 grammar.

**Coverage differs too.** Lisp FUF unifies some inputs that CFUF does not: 364 against 356 of the 366 SURGE inputs, and 97 against 74 of the 131 HUGG inputs. The table counts only inputs that both systems unify.

<details>
<summary>How this was measured</summary>

- **Machine:** Apple M3 Max, with both systems in the same Debian 13 container (arm64). SBCL 2.5.2, GCC 14.2, FUF 5.4 from the `melhadad/fuf` repository.
- **Inputs:** test inputs whose descriptions are identical in both packages: 366 for SURGE and 131 for HUGG.
- **Timed:** unification only, without producing the final text. CFUF's time includes translating the input into its internal graph, and SBCL's includes garbage collection.
- **Repetitions:** the average of two rounds. Each round ran every input 8 (SURGE) or 30 (HUGG) times on SBCL, and 100 times on CFUF, or 10 for inputs above 3,000 branches.
- **Limits:** 10,000 backtracking points for Lisp FUF; 2,500 (SURGE) and 60,000 (HUGG) branches for CFUF.
- **Grammars:** the "same 1999 grammar" is `lisp/surge/surge-no-wait.l`, the expanded Lisp form of the SURGE version that CFUF runs. The two files are nearly identical in size but have not been checked rule by rule. SURGE 2.2 has changed since.
- **Repeatability:** the two rounds agreed within 1% for CFUF, 9% for SURGE on SBCL and about 25% for HUGG on SBCL, where times are short.

Per-input results are in [benchmark/results](benchmark/results). To repeat the comparison, with `sbcl` installed (it takes several minutes, mostly on Hebrew inputs that CFUF cannot unify):

```sh
git clone https://github.com/melhadad/fuf.git ../fuf
FUF_ROOT=$PWD/../fuf benchmark/run.sh
```
</details>

## Test results

- **English:** 407 of the 439 SURGE sentences match the expected text exactly. Of the other 32, 14 produce no sentence and the rest differ, often slightly.
- **Against the original program:** 360 of 362 saved English results from 2002 are reproduced exactly, and 70 of 77 Hebrew results from 1999. The remainder differ only where the grammar chooses at random. For the English comparison, `control` conditions were treated as true, as in the test program that made those files.
- **Hebrew:** CFUF builds the sentence structure but prints no Hebrew text, because the linearizer was never ported from Lisp.

`run_tests.sh` compares each suite with the results recorded in `tests/expected`. A suite marked `ok` behaves as recorded, including its known mismatches.

Tested on Apple silicon (Apple clang 21) and arm64 Debian 12 and 13 (GCC 12 and 14). Intel machines and Windows have not been tested.

## License

CFUF is released under the [MIT License](LICENSE), by agreement of Mark Kharitonov and Michael Elhadad. This applies to the CFUF code on both branches (`src/core`, `src/front-end`, `src/addons`, its Scheme support files, and the 2026 additions) and to the SURGE grammar.

The repository also contains code by others, which keeps its own license:

- **SCM**, the Scheme interpreter in `src/scm5b3`, together with its files in `scm/toplevel` and `src/front-end/scm/scm.h`: GNU GPL version 2 or later, with an exception that allows linking it into programs under other licenses. See [src/scm5b3/COPYING](src/scm5b3/COPYING) and the notice at the top of each file.
- **SLIB**, the Scheme library in `scm/slib`: permissive terms, stated in each file.
- **HUGG**, the Hebrew grammar in `scm/hugg` and `lisp/hugg`, is by Yael Netzer. The MIT License here does not cover it.
