/// Um caixa registra cada tentativa de pagamento como (valor_em_centavos, aprovado).
/// Retorne o maior valor entre os pagamentos aprovados.
/// Se nenhuma tentativa foi aprovada, retorne None.
/// Um pagamento aprovado de zero centavos é válido e pode resultar em Some(0).

fn maior_pagamento_aprovado(pagamentos: &[(u32, bool)]) -> Option<u32> {
    if pagamentos.is_empty() {
        return None;
    }

    let mut maior_pagamento = None;

    for pagamento in pagamentos {
        if !pagamento.1 {
            continue;
        }

        if pagamento.0 >= maior_pagamento.unwrap_or(pagamento.0) {
            maior_pagamento = Some(pagamento.0);
        }
    }

    maior_pagamento
}

fn main() {
    assert_eq!(maior_pagamento_aprovado(&[(900, true), (2500, false), (1200, true)]), Some(1200));
    assert_eq!(maior_pagamento_aprovado(&[(1800, true), (600, true)]), Some(1800));
    assert_eq!(maior_pagamento_aprovado(&[(0, true), (500, false)]), Some(0));
    assert_eq!(maior_pagamento_aprovado(&[(2500, false)]), None);
    assert_eq!(maior_pagamento_aprovado(&[]), None);
}
