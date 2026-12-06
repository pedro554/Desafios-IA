def min_conferencias(janelas: list[tuple[int, int]]) -> int:
    resultant = []
    processed = []
    janelas = sorted(janelas, key=lambda x: x[1])
    for i, f in janelas:
        r = []
        if (i, f) in processed:
            continue
        for x in range(len(janelas)):
            if janelas[x] in processed:
                continue
            ini, fim = janelas[x][0], janelas[x][1]
            if max(i, ini) <= min(f, fim):
                processed.append(janelas[x])
                r.append(janelas[x])
        if r:
            resultant.append(r)

    return len(resultant)


print(min_conferencias([(1, 4), (2, 5), (5, 7), (6, 8)])) # 2
print(min_conferencias([(4, 8), (1, 4), (4, 4)])) # 1
print(min_conferencias([(1, 2), (2, 3), (3, 4)])) # 2
print(min_conferencias([(1, 10), (1, 2), (8, 9)])) # 2