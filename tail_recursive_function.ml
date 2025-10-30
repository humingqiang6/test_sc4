(* Função recursiva de cauda para calcular o fatorial de um número *)
let factorial n =
  let rec factorial_acc n acc =
    match n with
    | 0 -> acc
    | _ -> factorial_acc (n - 1) (n * acc)
  in
  factorial_acc n 1

(* Exemplo de uso *)
let () =
  print_int (factorial 5);
  print_newline ()