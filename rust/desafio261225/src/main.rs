fn caixas_necessarias(itens: u32, capacidade: u32) -> u32 {
    itens.div_ceil(capacidade)
}
fn main() {
    assert_eq!(caixas_necessarias(13, 5), 3);
}
