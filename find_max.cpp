#include <iostream>
#include <fstream>
#include <vector>
#include <algorithm>
#include <random>
#include <string>

std::string generateRandomFileName() {
    const std::string charset = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(0, charset.size() - 1);
    
    std::string fileName = "random_";
    for (int i = 0; i < 10; ++i) {
        fileName += charset[dis(gen)];
    }
    fileName += ".txt";
    
    return fileName;
}

int main() {
    // Пример массива
    std::vector<int> array = {3, 7, 2, 9, 1, 5, 8};
    
    // Найти максимальное значение
    int max_value = *std::max_element(array.begin(), array.end());
    
    // Сгенерировать случайное имя файла
    std::string fileName = generateRandomFileName();
    
    // Сохранить максимальное значение в файл
    std::ofstream outFile(fileName);
    if (outFile.is_open()) {
        outFile << max_value << std::endl;
        outFile.close();
        std::cout << "Максимальное значение " << max_value << " сохранено в файл " << fileName << std::endl;
    } else {
        std::cerr << "Не удалось создать файл " << fileName << std::endl;
        return 1;
    }
    
    return 0;
}