def contar_movimentos(codigos: list[int]) -> dict[int, int]:
    resultado = {}

    for codigo in codigos:
        if resultado.get(codigo) is None:
            resultado[codigo] = 1
        else:
            resultado[codigo] += 1

    return resultado

print(contar_movimentos([42, 17, 42, 8, 17, 42]))
print(contar_movimentos([7, 7, 7]))
print(contar_movimentos([4, 9]))
print(contar_movimentos([999999]))
print(contar_movimentos([]))