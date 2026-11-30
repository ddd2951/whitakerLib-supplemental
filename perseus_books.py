#!/usr/bin/env python3
"""Pick 100 Perseus Latin works and write them as word lists for WORDS.

Usage: perseus_books.py CANONICAL_LATINLIT_DATA OUT_DIR

One edition per work (the one with the most words). Every author's largest work
first, then the largest remaining works, until 100. Words are what the old
books had: ASCII letters only, lowercased, one per line. Body text only;
notes, bibliography and editorial apparatus are dropped.
"""
import glob, os, re, sys
import xml.etree.ElementTree as ET

CTS = '{http://chs.harvard.edu/xmlns/cts}'
DROP = {'note', 'bibl', 'ref', 'figure', 'del', 'orig', 'sic', 'gap'}
COUNT = 100
LIGATURES = {'aelig': 'ae', 'AElig': 'Ae', 'oelig': 'oe', 'OElig': 'Oe'}


def local(tag):
    return tag.rsplit('}', 1)[-1] if isinstance(tag, str) else ''


def text(node):
    # Dropped elements lose their content but keep their tail (the text after them).
    out = [node.text or '']
    for child in node:
        if local(child.tag) not in DROP:
            out.append(text(child))
        out.append(child.tail or '')
    return ' '.join(out)


def cts_name(path, tag):
    try:
        for e in ET.parse(path).getroot().iter(CTS + tag):
            return ' '.join(e.text.split())
    except (ET.ParseError, OSError):
        pass
    return '?'


def entity(m):
    # Perseus files use HTML entities XML doesn't define; keep ligatures as letters.
    return LIGATURES.get(m.group(1), ' ')


def words_of(f):
    xml = re.sub(r'&(?!(?:amp|lt|gt|quot|apos|#\w+);)(\w+);', entity, open(f, encoding='utf-8').read())
    body = next(e for e in ET.fromstring(xml).iter() if local(e.tag) == 'body')
    return [w.lower() for w in re.findall(r'[A-Za-z]+', text(body))]


def main(data, out):
    works = {}
    for f in glob.glob(os.path.join(data, '*/*/*.perseus-lat*.xml')):
        try:
            words = words_of(f)
        except (ET.ParseError, StopIteration) as e:
            print(f'skip {f}: {e}', file=sys.stderr)
            continue
        work = os.path.dirname(f)
        if work not in works or len(words) > len(works[work][1]):
            works[work] = (f, words)

    rows = []
    for work, (f, words) in works.items():
        author = cts_name(os.path.join(os.path.dirname(work), '__cts__.xml'), 'groupname')
        title = cts_name(os.path.join(work, '__cts__.xml'), 'title')
        rows.append((len(words), author, title, os.path.basename(f).rsplit('.', 2)[0], words))

    rows.sort(key=lambda r: -r[0])
    picked, authors = [], set()
    for r in rows:
        if r[1] not in authors:
            authors.add(r[1])
            picked.append(r)
    picked += [r for r in rows if r not in picked][:COUNT - len(picked)]
    assert len(picked) == COUNT, len(picked)

    os.makedirs(out, exist_ok=False)
    with open(os.path.join(out, 'BOOKS.tsv'), 'w') as index:
        index.write('book\twords\tauthor\ttitle\n')
        for n, author, title, urn, words in sorted(picked, key=lambda r: r[3]):
            with open(os.path.join(out, urn + '.words'), 'w') as book:
                book.write('\n'.join(words) + '\n')
            index.write(f'{urn}\t{n}\t{author}\t{title}\n')
    print(f'{len(works)} works, {len(authors)} authors; picked {COUNT}, '
          f'{sum(r[0] for r in picked)} words')


if __name__ == '__main__':
    main(*sys.argv[1:])
