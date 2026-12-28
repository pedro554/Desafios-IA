'''
Um operador adiciona produtos a uma lista de separação e pode desfazer a última inclusão. Você recebe uma lista acoes
na ordem em que elas ocorreram.

- Um inteiro positivo adiciona o código do produto ao fim da lista.
- 0 remove o último código ainda presente. Se a lista estiver vazia, ela continua vazia.

Retorne a lista final de códigos, na ordem em que foram adicionados. O mesmo código pode aparecer mais de uma vez.
'''

def aplicar_acoes(acoes: list[int]) -> list[int]:
    result: list[int] = []
    for acao in acoes:
        if acao == 0:
            if result:
                result.pop()
            continue

        result.append(acao)
    return result

print(aplicar_acoes([12, 25, 0, 31]))
print(aplicar_acoes([8, 8, 0]))
print(aplicar_acoes([4, 9, 0, 0]))
print(aplicar_acoes([0, 0, 7]))
print(aplicar_acoes([]))
print(aplicar_acoes([5, 0, 0, 9, 0]))