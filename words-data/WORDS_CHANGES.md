# Changes to WORDS' words

These are WORDS' four data files as whitakerLib builds from them. They start from revision `1f2f0fb0867a` of
[mk270/whitakers-words](https://github.com/mk270/whitakers-words), and only the lines below differ, newest first.
`MANIFEST.sha256` holds their hashes. They stay under Whitaker's licence (`LICENCE.txt`), so anyone can use the
changes however they want.

How each change was found and checked is in [whitakerLib's README](https://github.com/ddd2951/whitakerLib#changes-to-words-words), under "Changes to WORDS' words".

A change can move reading numbers. Code that saves readings by number should pin a version of the library.

## 2026-12-06, *quae*, *Homerus*, *Homeritae*

### The relative *quae*

**Found.** Testing *Puer arma vidit, quae in agro iacebant* ("the boy saw the weapons, which were lying in the
field") with the Sentence rules, *quae* was not taken as the relative of *arma*. The link left neither word a
reading. *quae* had no neuter plural reading as the relative pronoun.

**Deduced.** WORDS gives the same. Its neuter plural *quae* is only "any" and "whoever", never "which". WORDS builds
each *qui*-type pronoun from several DICTLINE lines, one per group of endings. The relative's neuter plural line
pointed at variant 9, whose neuter plural is *qua*, the form of the indefinite (*si qua*, *aliqua*). The relative's
neuter plural is *quae*, variant 8.

**Changed.** `DICTLINE.GEN` line 32527, one character.

```text
- qu  zzz  PRON   1 9 REL   X X X A O who; that; which, what; of which kind/degree; person/thing/time/point that;
+ qu  zzz  PRON   1 8 REL   X X X A O who; that; which, what; of which kind/degree; person/thing/time/point that;
```

**Measured.** 15 words of the 102 books change, and nothing else. *quae*, *quaeque*, *quaene*, *quaeve*, *quaeue*,
*qvae*, *siquae* and *ecquae* gain the relative's nominative and accusative neuter plural. In *quae* they come after
its other readings, which keep their numbers. *qua*, *quaque*, *quave*, *qva*, *siqua*, *nequa* and *ecqua* lose the
same two, which were wrong, so their later readings move down by two.

### *Homerus*

**Found.** Testing Sager's *Homerus est dictus fons poëtarum* ("Homer is called the fountain of poets", Tabulae,
p. 24) with the Sentence rules, *Homerus* was not taken as the subject of *est*. It had no reading at all.

**Deduced.** WORDS has no Homer. Capitalised, *Homerus* is unknown to WORDS too. Lowercase, WORDS reads *homerus*
as *humerus*, "upper arm", through its spelling trick for *o* in place of *u*, which it tries only when nothing
matches directly. WORDS does have other names (*Vergilius*, *Cicero*, *Hector*), so this is a gap, not a convention.

**Changed.** One line added at the end of `DICTLINE.GEN`, in the layout of *Hector*'s, so no other DICTLINE word's
number moves. H is Greece in WORDS' table of regions, X the source, since the line is not from a dictionary.

```text
+ Homer  Homer  N      2 1 M N          X X H C X Homer; (Greek epic poet, author of the Iliad and the Odyssey);
```

**Measured.** About 360 occurrences in the books change, all to Homer.

- *homerus* (100), *homero* (84), *homerum* (70), *homeri* (57), *homere* (3, Ovid's vocative, *Musis comitatus,
  Homere*), *homerique* and *homeros* lose the "upper arm" reading, because the direct match now wins over the
  spelling trick. None of them meant "shoulder" in any of the books. *homere* also loses "bury" (*humare*), from
  the same trick.
- *homericus* and its forms (about 40), unknown before, now read as Homer with WORDS' suffix *-ic*, "Homeric".
- *homeros* in Petronius (*ita nunc Homeros dicit*) is the Greek nominative. It reads as an accusative plural of
  Homer, the right name if not the right form.

### *Homeritae*

**Found.** In the measurement of *Homerus*, Pliny's *Homeritae* and *Homeritas*, unknown before, now read as Homer
with WORDS' suffixes *-it* ("having, provided with") and *-itas* ("-ness"). They are the Himyarites, a people of
south-west Arabia, nothing to do with Homer.

**Deduced.** WORDS has no entry for them, so with the new Homer stem its suffix rules built the nearest-looking
word. A direct entry wins over a suffix, as Homer won over *humerus*.

**Changed.** One line added after Homer's, in the layout of *Belgae*'s. G marks a people, Q is the Near East.

```text
+ Homerit  Homerit  N      1 1 M G          X X Q E X Homeritae (pl.); (people of SW Arabia, the Himyarites - in Pliny);
```

**Measured.** *homeritae* and *homeritas* read as the people. Pliny's *Homeritae* is the nominative plural and
*numerosissimos esse Homeritas* the accusative plural, and both are there.

### Numbers that move

The two new DICTLINE lines come before the words gen numbers after DICTLINE, *esse* and UNIQUES' 79 words. Their
dictionary word numbers move up by two, and so does `kFirstUnique` (39336 to 39338). 257 words of the books differ
only in that number. Their readings are the same.
