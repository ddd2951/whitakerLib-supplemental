# whitakerLib 0.4.1 — WORDS verification

This is where I show how whitakerLib 0.4.1 ended up giving the same answers as Ada WORDS. Across 102 Latin books
and 4.66 million words they agree on every word, except the words WORDS guesses at and 3 occurrences of *pilula*
and *seconda* (WORDS bug #20).

0.4.1 is the last version I compare with WORDS. From here on the library is compared with its own previous version,
so it will slowly move away from WORDS, and that's on purpose.

## Why I stopped at 0.4.1

While comparing the two I found bugs in WORDS itself and fixed 19 of them in my own build. My first try at #20 got
*pilula* and *seconda* right but broke other words, and that made me ask when to stop fixing WORDS. If I keep going,
I'm measuring the library against something I keep changing myself, and most of what I want to change next takes the
library further from WORDS anyway.

Comparing Ada, the old library and the new one at once also gets in the way of how I want to work: have an idea,
test it, see what changed, move on. What I want from the oracle now is to tell me what changed, not how much I
agree with WORDS.

## What's here

Each folder has its own licence.

- `words-5dd8ca5/` is the version of WORDS I compared against, with my 19 fixes, under WORDS' own licence.
- `words-data/` is WORDS' data as whitakerLib builds from it since 0.4.1, with every change listed in
  `WORDS_CHANGES.md`, under WORDS' own licence.
- `oracle/` is the tool I used to do the comparisons, under EUPL 1.2 like the library.
- `BOOKS.tsv` lists the 102 books.
- `CAPTURES.sha256` holds the hash of WORDS' output for each book.
- `record-0.4.1/` is the oracle's report for whitakerLib [`v0.4.1`](https://github.com/ddd2951/whitakerLib/tree/v0.4.1).
- `REPLICATE.md` explains how to reproduce it all from public sources.

## WORDS, as compared against

`words-5dd8ca5/` is a plain copy of the `combined_fixes` branch of my fork
[`ddd2951/whitakers-words`](https://github.com/ddd2951/whitakers-words/tree/combined_fixes) at `da6b35f`, with fixes
#1 to #19 for the bugs the comparisons found. I didn't want to copy those bugs into whitakerLib just to get matching
results. `5dd8ca5` is the commit in my own WORDS repo that the captures were made with; `da6b35f` is the same source,
published on the fork as one commit.
Some of these I sent upstream to [mk270/whitakers-words](https://github.com/mk270/whitakers-words/pulls?q=is%3Apr+author%3Addd2951),
and they've been merged there.

| # | Bug | Fix | Regression examples |
| --- | --- | --- | --- |
| 1 | Syncope state | Restore dictionary candidates after syncope. | [amasti perseu][05] |
| 2 | Enclitic syncope | Apply syncope to the base before attaching its enclitic. | [amastique][05] |
| 3 | Comment reader | Ignore stale buffer text when reading comments. | [qualicumque][30] |
| 4 | Slur and tackon state | Restore candidates after failed slur or rejected tackon attempts. | [inminet cotto][05]; [egomet aequicum][30] |
| 5 | vis syncope | Accept vis-syncope only for perfect-system verbs. | [amasti; reseret][05] |
| 6 | Enclitic state | Restore failed-attempt state and freshly look up the enclitic base. | [attene; traque][05] |
| 7 | Unique part | Keep the correct part of speech for unique entries. | [eadem; vis][10] |
| 8 | Compound numbers | Reset numeral flags between word splits, fixing the [#70][issue70] crash. | [bestiasviginti; unietvicensimae][05] |
| 9 | Repeated PACK/UNIQUES | Prevent fixes-only passes from repeating PACK/UNIQUES readings. | [quoque; quicumque][05] |
| 10 | Repeated adverbs | Derive one adverb per qualifying record, preserving its meaning. | [die; magneque][05] |
| 11 | Unique adverb ending | Skip regular adverb derivation for unique adjectives. | [mi][05] |
| 12 | Full enclitic result | Keep all 40 trick readings plus their outer enclitic marker. | [famamnotaque][05] |
| 13 | Packon boundary | Match the full packon name: cum and cumque are distinct. | [quocumque; quibuscum][05] |
| 14 | Suffix fallback | Use accumulated suffix results when deciding prefix fallback. | [admetus; appius][05] |
| 15 | Qu grouping | Keep direct readings outside Qu addon groups. | [nequiquam; ecquid][05] |
| 16 | Orphan add-ons | Remove addon markers when all their readings are trimmed. | [tuscis; nune][05] |
| 17 | Qu folding | Fold u/v and i/j consistently in Qu routing. | [cvi; cvivs][05] |
| 18 | Nested tackons | Retain accepted inner tackon markers. | [huiuscemodi; huiuscecemodi][05] |
| 19 | Ending lookup | Fold final v/u and j/i before ending lookup. | [senatv; cuj][05] |
| 20 | Lost full results (open) | Fixed parse arrays overflow and the exception is swallowed as UNKNOWN. | pilula; seconda |

The regression links lead to the test files in my WORDS branch. #20 is still open, so it's a known defect of WORDS
in this build.

[05]: https://github.com/ddd2951/whitakers-words/tree/combined_fixes/test/05_multusque/
[10]: https://github.com/ddd2951/whitakers-words/tree/combined_fixes/test/10_aeneid/
[30]: https://github.com/ddd2951/whitakers-words/tree/combined_fixes/test/30_qualdupes/
[issue70]: https://github.com/mk270/whitakers-words/issues/70
