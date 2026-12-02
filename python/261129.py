def pico_de_atendimentos(atendimentos: list[tuple[int, int]]) -> tuple[int, int]:
    if not len(atendimentos) in range(1, 200000):
        return (0, -1)

    # variavel para guardar a lista com os atendimentos simultaneos
    resultado_final = []
    atendimentos.sort(key=lambda x: x[0])

    # um atendimento está ativo no minuto t quando inicio <= t < fim.
    # alimenta a lista com os atendimentos simultaneos
    for i in range(len(atendimentos)):
        inicio = atendimentos[i][0]
        sequencia = []
        for x in range(len(atendimentos)):
            if inicio in range(atendimentos[x][0], atendimentos[x][1]):
                sequencia.append(atendimentos[x])
        resultado_final.append(sequencia)

    # pega a maior sequencia de atendimentos simultaneos
    maior_sequencia = []
    print(resultado_final)
    for x in resultado_final:
        if len(x) > len(maior_sequencia):
            maior_sequencia = x

    quantidade = len(maior_sequencia)

    # pega o primeiro minuto
    maior_sequencia.sort(key=lambda x: x[0], reverse=True)
    minuto = maior_sequencia[0][0]
    return (quantidade, minuto)


print(pico_de_atendimentos([(4, 9), (0, 5), (2, 6)]))  # (3, 4)
print(pico_de_atendimentos([(1, 4), (2, 4), (4, 8), (4, 6), (5, 7)]))  # (3, 5)
print(pico_de_atendimentos([(8, 10), (1, 3), (8, 11), (2, 4)]))  # (2, 2)
print(pico_de_atendimentos([]))  # (0, -1)
print(pico_de_atendimentos([(0, 1)]))  # (1, 0)
print(pico_de_atendimentos([(3, 5), (3, 5), (3, 5)]))  # (3, 3)
print(pico_de_atendimentos([(0, 2), (2, 4), (4, 6)]))  # (1, 0)
print(pico_de_atendimentos([(0, 10**9), (10**9 - 1, 10**9)]))  # (2, 999999999)

'''
melhor desempenho sugerido pela IA

def pico_de_atendimentos(atendimentos: list[tuple[int, int]]) -> tuple[int, int]:
    variacoes: dict[int, int] = {}

    for inicio, fim in atendimentos:
        variacoes[inicio] = variacoes.get(inicio, 0) + 1
        variacoes[fim] = variacoes.get(fim, 0) - 1

    ativos = 0
    maior_quantidade = 0
    primeiro_minuto = -1

    for minuto in sorted(variacoes):
        ativos += variacoes[minuto]

        if ativos > maior_quantidade:
            maior_quantidade = ativos
            primeiro_minuto = minuto

    return maior_quantidade, primeiro_minuto
'''
