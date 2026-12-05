from pathlib import Path

here = Path(__file__).resolve().parent
datadir = here.parent

frequencies = {}
with open(datadir / 'example-input.txt') as fp:
    for line in fp:
        id = int(line.rstrip())
        frequencies[id] = (frequencies.get(id) or 0) + 1
print(frequencies)

sort_frequencies = {}

for id, count in frequencies.items():
    sort_frequencies.setdefault(count, []).append(id)

print(sort_frequencies)

# for x in range(max(frequencies.keys())):
gen_sorted_frequencies = (
    x
    for x in range(max(sort_frequencies.keys()) + 1, 0, -1)
    if sort_frequencies.get(x) is not None
        # print(f"{x} : {sort_frequencies[x]}"
)

cache = []
stop = False
for count in gen_sorted_frequencies:
    if stop: break
    print(f"{count} : {sort_frequencies[count]}")
    for id in sort_frequencies[count]:
        cache.append(id)
        if len(cache) == 3: stop = True

print(cache)
a, b, c = cache
print(a*b*c)