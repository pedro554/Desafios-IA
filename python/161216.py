def primeiro_produto_repetido(leituras: list[int]) -> int | None:
    x = set()
    for leitura in leituras:
        if leitura in x:
            return leitura
        x.add(leitura)
    return None


print(primeiro_produto_repetido([17, 42, 42, 17]))
print(primeiro_produto_repetido([8, 3, 5, 8]))
print(primeiro_produto_repetido([9, 9]))
print(primeiro_produto_repetido([12, 25, 31]))
print(primeiro_produto_repetido([7]))
print(primeiro_produto_repetido([]))