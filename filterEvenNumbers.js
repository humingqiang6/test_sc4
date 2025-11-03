const fs = require('fs');
const path = require('path');

/**
 * Filters even numbers from an array and saves them to a randomly named file
 * @param {number[]} array - The input array of numbers
 * @param {string} outputDir - The directory where the file should be saved (default is current directory)
 * @returns {string} - The path of the file that was created
 */
function filterEvenNumbersAndSave(array, outputDir = './') {
    // Filter even numbers from the array
    const evenNumbers = array.filter(num => num % 2 === 0);
    
    // Generate a random filename
    const randomFileName = `even_numbers_${Date.now()}_${Math.floor(Math.random() * 10000)}.json`;
    const filePath = path.join(outputDir, randomFileName);
    
    // Save the filtered array to the file
    fs.writeFileSync(filePath, JSON.stringify(evenNumbers, null, 2));
    
    console.log(`Filtered even numbers saved to: ${filePath}`);
    console.log(`Even numbers: [${evenNumbers.join(', ')}]`);
    
    return filePath;
}

// Example usage:
const testArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 15, 20, 25, 30];
const savedFilePath = filterEvenNumbersAndSave(testArray);

module.exports = { filterEvenNumbersAndSave };