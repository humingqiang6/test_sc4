open System
open System.IO

// Function to generate a random filename
let generateRandomFileName extension =
    let random = Random()
    let chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    let fileName = 
        [1..10] 
        |> List.map (fun _ -> chars.[random.Next(chars.Length)])
        |> List.toArray
        |> String
    sprintf "%s%s" fileName extension

// Function to process a list of numbers
let processNumbers numbers =
    numbers
    |> List.map (fun x -> x * x)  // Square each number
    |> List.filter (fun x -> x > 10)  // Keep only squares greater than 10
    |> List.sort  // Sort in ascending order

// Example list of numbers to process
let originalNumbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

// Process the numbers
let processedNumbers = processNumbers originalNumbers

// Generate a random filename
let fileName = generateRandomFileName ".txt"

// Write the results to the file
let content = 
    sprintf "Original numbers: %A\nProcessed numbers (squared, filtered > 10, sorted): %A" 
            originalNumbers processedNumbers

File.WriteAllText(fileName, content)

printfn "Original numbers: %A" originalNumbers
printfn "Processed numbers: %A" processedNumbers
printfn "Results saved to file: %s" fileName