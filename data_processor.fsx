open System
open System.IO

// Function to process data using pipeline
let processDataAndSave () =
    // Sample data to process
    let data = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]
    
    // Process the data using pipeline
    let processedData = 
        data
        |> List.map (fun x -> x * x)  // Square each number
        |> List.filter (fun x -> x > 10)  // Keep only numbers greater than 10
        |> List.sort  // Sort the results
        |> List.map (fun x -> sprintf "Value: %d" x)  // Convert to string
    
    // Generate a random filename
    let random = Random()
    let fileName = sprintf "processed_data_%d.txt" (random.Next(10000, 99999))
    
    // Save to file
    File.WriteAllLines(fileName, processedData)
    
    printfn "Data processed and saved to %s" fileName
    printfn "Processed data: %A" processedData

// Execute the function
processDataAndSave ()