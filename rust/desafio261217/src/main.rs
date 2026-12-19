fn maior_sequencia_fechada(caixas: &[bool]) -> usize {
    if caixas.is_empty() {
        return 0;
    }

    let mut contagem = 0;
    let mut resultado = 0;

    for caixa in 0..caixas.len() {
        if caixas[caixa] {
            contagem += 1;
        } else {
            contagem = 0;
        }

        if contagem > resultado {
            resultado = contagem;
        }
    }

    resultado
}

fn main() {
    assert_eq!(maior_sequencia_fechada(&[true, true, false, true, true, true]), 3);
    assert_eq!(maior_sequencia_fechada(&[true, true, false, true]), 2);
    assert_eq!(maior_sequencia_fechada(&[true, true, true]), 3);
    assert_eq!(maior_sequencia_fechada(&[true]), 1);
    assert_eq!(maior_sequencia_fechada(&[false, false]), 0);
    assert_eq!(maior_sequencia_fechada(&[]), 0);
}
