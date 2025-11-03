use dotenv::dotenv;
use std::env;

fn main() {
    dotenv().ok();

    let mut message = String::new();
    message = env::var("SEGREDO").expect("Variável não encontrada");
    println!("{}", message);
}
