(* Função OCaml recursiva de cauda que calcula a soma de 1 a n *)
let soma_tail_recursive n =
  let rec aux acc i =
    if i > n then
      acc
    else
      aux (acc + i) (i + 1)
  in
  aux 0 1;;

(* Exemplo de uso *)
print_int (soma_tail_recursive 10);; (* Deve imprimir 55 *)
print_newline ();;