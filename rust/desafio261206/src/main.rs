pub fn distancias_ate_aumento(leituras: &[i32], limite: i32) -> Vec<usize> {
    if leituras.is_empty() {
        return vec![];
    }
    
    let mut result = vec![0; leituras.len()];

    for i in 0..leituras.len() {
        let mut distance = 0;
        let mut found = false;
        for j in i..leituras.len() {
            if leituras[j] >= leituras[i] + limite {
                found = true;
                break
            }
            distance += 1;
        }
        if found {
            result[i] = distance;
        }
    }

    result
}

fn main() {
    let leituras1 = [10, 13, 11, 16, 18];
    let leituras2 = [-5, -2, -2, 1];
    let leituras3 = [9, 7, 5];
    println!("{:?}", distancias_ate_aumento(&leituras1, 4)); // [3, 3, 1, 0, 0]
    println!("{:?}", distancias_ate_aumento(&leituras2, 3)); // [1, 2, 1, 0]
    println!("{:?}", distancias_ate_aumento(&leituras3, 1)); // [0, 0, 0]
}
