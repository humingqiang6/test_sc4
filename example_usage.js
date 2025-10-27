const { filterEvenNumbersAndSave } = require('./filterEvenNumbers');

// 示例1: 基本使用
console.log('=== 示例 1: 基本使用 ===');
const array1 = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const file1 = filterEvenNumbersAndSave(array1);
console.log(`保存的文件: ${file1}\n`);

// 示例2: 包含负数的数组
console.log('=== 示例 2: 包含负数 ===');
const array2 = [-5, -4, -3, -2, -1, 0, 1, 2, 3, 4, 5];
const file2 = filterEvenNumbersAndSave(array2);
console.log(`保存的文件: ${file2}\n`);

// 示例3: 只有奇数的数组
console.log('=== 示例 3: 只有奇数 ===');
const array3 = [1, 3, 5, 7, 9];
const file3 = filterEvenNumbersAndSave(array3);
console.log(`保存的文件: ${file3}\n`);

// 示例4: 只有偶数的数组
console.log('=== 示例 4: 只有偶数 ===');
const array4 = [2, 4, 6, 8, 10];
const file4 = filterEvenNumbersAndSave(array4);
console.log(`保存的文件: ${file4}\n`);

// 示例5: 空数组
console.log('=== 示例 5: 空数组 ===');
const array5 = [];
const file5 = filterEvenNumbersAndSave(array5);
console.log(`保存的文件: ${file5}\n`);