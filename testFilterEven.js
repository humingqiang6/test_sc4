const { filterEvenNumbersAndSave } = require('./filterEvenNumbersModule');

// 测试用例1
console.log('测试用例1:');
const testArray1 = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const resultFile1 = filterEvenNumbersAndSave(testArray1, '/workspace');
console.log('返回的文件路径:', resultFile1);

// 测试用例2
console.log('\n测试用例2:');
const testArray2 = [11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22];
const resultFile2 = filterEvenNumbersAndSave(testArray2, '/workspace');
console.log('返回的文件路径:', resultFile2);

// 测试用例3 - 包含负数
console.log('\n测试用例3 (包含负数):');
const testArray3 = [-5, -4, -3, -2, -1, 0, 1, 2, 3, 4, 5];
const resultFile3 = filterEvenNumbersAndSave(testArray3, '/workspace');
console.log('返回的文件路径:', resultFile3);