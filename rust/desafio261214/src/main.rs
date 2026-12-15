fn proxima_coleta(horarios: &[u16], solicitado: u16) -> Option<u16> {
    let mut inicio = 0;
    let mut fim = horarios.len();

    while inicio < fim {
        let meio = inicio + (fim - inicio) / 2;

        if horarios[meio] < solicitado {
            inicio = meio + 1;
        } else {
            fim = meio;
        }
    }

    horarios.get(inicio).copied()
}

fn main() {
    let a = [480, 540, 600];
    let b = [480, 540, 600];
    let c = [480, 540, 600];
    let d = [480];
    let e = [480, 540, 600];
    let f = [];

    println!("a: {:?}", proxima_coleta(&a, 540));
    println!("b: {:?}", proxima_coleta(&b, 500));
    println!("c: {:?}", proxima_coleta(&c, 420));
    println!("d: {:?}", proxima_coleta(&d, 480));
    println!("e: {:?}", proxima_coleta(&e, 601));
    println!("f: {:?}", proxima_coleta(&f, 540));
}
