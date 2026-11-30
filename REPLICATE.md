# Replicating the 0.4.1 record

The captures were made once, on 2026-11-23, and the record in `record-0.4.1/` on 2026-11-30. These steps rebuild
both from public sources and check them against `CAPTURES.sha256` and the record. Tested on Linux with GNAT
(gnatmake 16.2.1).

1. **The books.** Clone [PerseusDL/canonical-latinLit](https://github.com/PerseusDL/canonical-latinLit) and check
   out `1b9f321`. Make the 100 works, then the two plays it adds:

   ```sh
   python3 perseus_books.py canonical-latinLit/data books
   python3 -c 'import sys, importlib.util as u; s = u.spec_from_file_location("p", "perseus_books.py"); p = u.module_from_spec(s); s.loader.exec_module(p)
   for urn in ("phi0119.phi001", "phi1017.phi001"):
       a, w = urn.split("."); open(f"books/{urn}.words", "w").write("\n".join(p.words_of(f"canonical-latinLit/data/{a}/{w}/{urn}.perseus-lat2.xml")) + "\n")'
   ```

2. **WORDS.** Build `words-5dd8ca5/` with plain gnatmake:

   ```sh
   (cd words-5dd8ca5 && mkdir obj bin &&
    sed 's/@[a-z_]*@/./g' src/latin_utils/latin_utils-config.adb.in > src/latin_utils/latin_utils-config.adb &&
    gnatmake -q -D obj -Isrc/latin_utils -Isrc/support_utils -Isrc/words_engine -Isrc/commands src/commands/words.adb -o bin/words)
   ```

   With GNAT 16.2.1 the binary's sha256 was `68c5d0b415e1537e8a64b5518cc99658a85c4439eb94c4dfa928c47e69c7b9a6`.
   Another compiler or version can build a different binary; what has to match is WORDS' output, checked in step 4.

3. **Capture.** Run WORDS over every book with the data it ran with (`words-5dd8ca5/data/`; `capture.sh` writes its
   own `WORD.MDV` and `WORD.MOD`):

   ```sh
   ./capture.sh words-5dd8ca5/bin/words words-5dd8ca5/data captures books/*.words
   ```

4. **Check.** `(cd captures && sha256sum -c ../CAPTURES.sha256)` should print OK for all 204 files.

5. **The record.** Clone whitakerLib at `v0.4.1`, give it WORDS' four source files, and run the oracle's `lines` on
   `captures` (it needs CMake 3.28 and GCC 16 with `-freflection`):

   ```sh
   git clone -b v0.4.1 https://github.com/ddd2951/whitakerLib
   cp words-5dd8ca5/data/{DICTLINE.GEN,INFLECTS.LAT,UNIQUES.LAT,ADDONS.LAT} whitakerLib/data/source/
   cmake -S oracle -B oracle/build -DCMAKE_BUILD_TYPE=Release -DWHITAKERLIB_DIR=$PWD/whitakerLib -DADA_DATA_DIR=$PWD/words-5dd8ca5/data
   cmake --build oracle/build --target lines
   oracle/build/lines captures report
   ```

   Every file in `report/` should equal the one in `record-0.4.1/`, except for the paths in the first two lines and
   the last line of `summary.txt`.
