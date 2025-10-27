#include <iostream>
#include <fstream>
#include <vector>
#include <algorithm>
#include <random>
#include <string>
#include <ctime>

// Function to generate a random filename
std::string generateRandomFilename() {
    const std::string charset = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
    const int filenameLength = 10; // Length of random filename
    
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(0, charset.size() - 1);
    
    std::string filename = "";
    for (int i = 0; i < filenameLength; ++i) {
        filename += charset[dis(gen)];
    }
    
    filename += ".txt"; // Add file extension
    return filename;
}

int main() {
    // Define an array of integers
    std::vector<int> arr = {3, 7, 2, 9, 1, 5, 12, 8, 4, 11};
    
    // Print the array
    std::cout << "Array: ";
    for (size_t i = 0; i < arr.size(); ++i) {
        std::cout << arr[i] << " ";
    }
    std::cout << std::endl;
    
    // Find the maximum element
    int maxElement = *std::max_element(arr.begin(), arr.end());
    
    std::cout << "Maximum element: " << maxElement << std::endl;
    
    // Generate a random filename
    std::string filename = generateRandomFilename();
    
    // Write the maximum element to the file
    std::ofstream outFile(filename);
    if (outFile.is_open()) {
        outFile << "Maximum element in the array: " << maxElement << std::endl;
        outFile.close();
        std::cout << "Maximum element saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Unable to open file for writing: " << filename << std::endl;
        return 1;
    }
    
    return 0;
}