# Changes to WORDS' words

These are WORDS' four data files as whitakerLib builds from them, starting from
[mk270/whitakers-words](https://github.com/mk270/whitakers-words) at `1f2f0fb0867a`. Only the lines below differ, and
their hashes are in `MANIFEST.sha256`. Whitaker gave WORDS freely for any use (`LICENCE.txt`), and these changes are
given the same way.

For now this list is kept by hand. Later, gen is planned to write it itself whenever the image changes. How each
change was found is in [whitakerLib's README](https://github.com/ddd2951/whitakerLib#changes-to-words-words). If you
save readings by number, pin a version of the library.

## 2026-12-06

### *quae*

Testing *Puer arma vidit, quae in agro iacebant*, *quae* could not be linked to *arma* as "which". WORDS reads neuter
plural *quae* only as "any" or "whoever", because the relative's line pointed at the endings that make *qua*. One
number fixes it.

```text
- qu  zzz  PRON   1 9 REL   X X X A O who; that; which, what; of which kind/degree; person/thing/time/point that;
+ qu  zzz  PRON   1 8 REL   X X X A O who; that; which, what; of which kind/degree; person/thing/time/point that;
```

In the 102 books, the readings of 15 spellings change and nothing else.

### *Homerus*

Testing Sager's *Homerus est dictus fons poëtarum*, *Homerus* had no reading at all. WORDS has no Homer, and written
lowercase it reads *homerus* as *humerus*, "upper arm". One line is added at the end of `DICTLINE.GEN`, so the other
DICTLINE words keep their numbers.

```text
+ Homer  Homer  N      2 1 M N          X X H C X Homer; (Greek epic poet, author of the Iliad and the Odyssey);
```

In the 102 books the library is measured on, 357 words now read as Homer.

### *Homeritae*

With Homer added, Pliny's *Homeritae* read as Homer too. They are the Himyarites, a people of south-west Arabia. A
line of their own fixes it.

```text
+ Homerit  Homerit  N      1 1 M G          X X Q E X Homeritae (pl.); (people of SW Arabia, the Himyarites - in Pliny);
```

The two new lines move the numbers of *esse* and the 79 words of UNIQUES up by two.
