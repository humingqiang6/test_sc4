open System
open System.IO

// Function to generate a random filename
let generateRandomFileName extension =
    let chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    let random = Random()
    let fileName = 
        [|1..10|] 
        |> Array.map (fun _ -> chars.[random.Next(chars.Length)])
        |> System.String
    sprintf "%s%s" fileName extension

// Function to process a list of numbers
let processNumbers numbers =
    let sum = List.sum numbers
    let average = List.average (List.map float numbers)
    let max = List.max numbers
    let min = List.min numbers
    let squared = List.map (fun x -> x * x) numbers
    
    sprintf """Original numbers: %A
Sum: %d
Average: %.2f
Max: %d
Min: %d
Squared values: %A""" numbers sum average max min squared

// Main execution
let numbers = [1; 5; 3; 9; 2; 8; 4; 7; 6; 10]

let processedOutput = processNumbers numbers

// Generate a random filename with .txt extension
let randomFileName = generateRandomFileName ".txt"

// Write the processed output to the file
File.WriteAllText(randomFileName, processedOutput)

printfn "Processed numbers: %s" processedOutput
printfn "Results saved to: %s" randomFileName