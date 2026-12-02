pub fn maior_trecho(produtos: &[i32], k: usize) -> usize {
    if produtos.len() <= 0 || produtos.len() > 200000 || k == 0 {
        return 0;
    }

    // lista para gravar os produtos que já foram
    let mut lista_produtos: Vec<i32> = Vec::new();
    // lista que vai gravar a maior sequência
    let mut lista_sequencia: Vec<i32> = Vec::new();
    // lista que grava a maior sequência
    let mut lista_maior_sequencia: Vec<i32> = Vec::new();

    for i in 0..produtos.len() {
        lista_produtos.clear();
        lista_sequencia.clear();

        for j in i..produtos.len() {
            // se o produto em questão não estiver na lista de produtos, adiciona a lista
            if !lista_produtos.contains(&produtos[j]) {
                lista_produtos.push(produtos[j]);
            }

            if lista_produtos.len() > k {
                break;
            }

            lista_sequencia.push(produtos[j]);
        }

        if lista_sequencia.len() > lista_maior_sequencia.len() {
            lista_maior_sequencia = lista_sequencia.clone();
        }

    }

    lista_maior_sequencia.len()
}

fn main() {
    let a: [i32; 0]  = [];
    let b = [7, 7];
    let c = [-1, -1, -1];
    let d = [1, 2, 3, 1, 2];
    let e = [4, 2, 4, 3, 3, 2, 2];
    let f = [5, 5, 8, 5, 5, 5];
    let g = [8, 3, 8, 9];
    println!("[]: {}", maior_trecho(&a, 2)); // ok
    println!("[7, 7]: {}", maior_trecho(&b, 0)); // ok
    println!("[-1, -1, -1]: {}", maior_trecho(&c, 1));
    println!("[1, 2, 3, 1, 2]: {}", maior_trecho(&d, 2));
    println!("[4, 2, 4, 3, 3, 2, 2]: {}", maior_trecho(&e, 2));
    println!("[5, 5, 8, 5, 5, 5]: {}", maior_trecho(&f, 1));
    println!("[8, 3, 8, 9]: {}", maior_trecho(&g, 3));
}

/*
Sugestão de melhoria: janela deslizante com HashMap.

use std::collections::HashMap;

pub fn maior_trecho(produtos: &[i32], k: usize) -> usize {
    if k == 0 {
        return 0;
    }

    let mut frequencias: HashMap<i32, usize> = HashMap::new();
    let mut esquerda = 0;
    let mut maior_tamanho = 0;

    for (direita, &codigo) in produtos.iter().enumerate() {
        *frequencias.entry(codigo).or_insert(0) += 1;

        while frequencias.len() > k {
            let codigo_removido = produtos[esquerda];
            let quantidade = frequencias.get_mut(&codigo_removido).unwrap();
            *quantidade -= 1;

            if *quantidade == 0 {
                frequencias.remove(&codigo_removido);
            }

            esquerda += 1;
        }

        let tamanho_atual = direita - esquerda + 1;
        maior_tamanho = maior_tamanho.max(tamanho_atual);
    }

    maior_tamanho
}
A ideia é **reaproveitar o trecho que você já percorreu**. Quando entra um código que faz a janela passar de `k` distintos, você tira produtos da esquerda até o trecho voltar a ser válido.

Por exemplo, com `[4, 2, 4, 3]` e `k = 2`, ao incluir o `3`, a janela fica com três códigos distintos. Tirar o primeiro `4` ainda deixa outro `4` na janela. Só depois de tirar o `2`, cuja frequência chega a zero, a janela volta a ter dois códigos distintos e fica `[4, 3]`. É por isso que o `HashMap` guarda **quantidades**, além dos códigos.

Cada posição entra na janela uma vez e sai no máximo uma vez. Isso dá **O(n) de tempo esperado** e **O(min(n, k + 1)) de memória auxiliar**.
*/
