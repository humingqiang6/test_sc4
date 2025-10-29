open System
open System.IO

// Function to process a list of numbers
let processNumbers numbers =
    // Example processing: calculate square of each number
    numbers |> List.map (fun x -> x * x)

// Function to generate a random filename
let generateRandomFileName extension =
    let random = Random()
    let chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    let nameLength = 10
    let randomName = 
        [1..nameLength] 
        |> List.map (fun _ -> chars.[random.Next(chars.Length)])
        |> List.toArray
        |> System.String
    sprintf "%s%s" randomName extension

// Main program
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

let processedNumbers = processNumbers numbers

printfn "Original numbers: %A" numbers
printfn "Processed numbers (squared): %A" processedNumbers

// Generate a random filename
let fileName = generateRandomFileName ".txt"
let filePath = Path.Combine(Environment.CurrentDirectory, fileName)

// Save the processed numbers to the file
let content = sprintf "Original numbers: %A\nProcessed numbers (squared): %A" numbers processedNumbers
File.WriteAllText(filePath, content)

printfn "Results saved to file: %s" filePath