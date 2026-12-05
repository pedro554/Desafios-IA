def distancias_ate_venda_maior(valores: list[int]) -> list[int]:
    r = [0] * len(valores)

    for i in range(len(valores)):
        passos = 0
        for x in range(i, len(valores)):
            if valores[x] > valores[i]:
                r[i] = passos
                break
            passos += 1

    return r


print(distancias_ate_venda_maior([500, 300, 400, 700, 600]))
print(distancias_ate_venda_maior([400, 400, 450, 900]))
print(distancias_ate_venda_maior([]))
print(distancias_ate_venda_maior([100]))
print(distancias_ate_venda_maior([250, 250, 250]))
