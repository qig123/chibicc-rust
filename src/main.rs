use std::{env, process};

fn main() {
    let args: Vec<String> = env::args().collect();
    if args.len() != 2 {
        eprintln!("{}: invalid number of arguments", args[0]);
        process::exit(1);
    }
    gen_instr(".global main");
    println!("main:");
    gen_instr(&format!("mov ${}, %rax", args[1]));
    gen_instr("ret");
    println!(".section .note.GNU-stack,\"\",@progbits");
}
fn gen_instr(instruction: &str) {
    println!("  {}", instruction);
}
