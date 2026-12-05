pub fn contar_pares_de_lotes(quantidades: &[u32], k: u32) -> u64 {
    if quantidades.len() < 2 || k < 2 {
        return 0;
    }

    let mut frequencia = vec![0_u64; k as usize];
    let mut total_pares = 0_u64;

    for &quantidade in quantidades {
        let resto = quantidade % k;
        let complemento = if resto == 0 { 0 } else { k - resto };
        total_pares += frequencia[complemento as usize];
        frequencia[resto as usize] += 1;
    }

    total_pares
}

fn main() {
    assert_eq!(contar_pares_de_lotes(&[1, 4, 2, 3, 6], 5), 3);
    assert_eq!(contar_pares_de_lotes(&[2, 2, 2, 2], 4), 6);
    assert_eq!(contar_pares_de_lotes(&[5, 10, 1], 5), 1);
    assert_eq!(contar_pares_de_lotes(&[1, 1, 1], 5), 0);
    assert_eq!(contar_pares_de_lotes(&[5], 5), 0);
}