# 过滤偶数并保存到文件

这个JavaScript函数可以过滤数组中的偶数，并将结果保存到一个随机命名的文件中。

## 功能

- 过滤输入数组中的所有偶数
- 生成随机命名的JSON文件
- 保存原始数组、偶数数组和偶数计数
- 支持负数和零

## 文件说明

- `filterEvenNumbers.js`: 主函数文件，包含核心功能
- `example_usage.js`: 使用示例文件
- 生成的文件: `even_numbers_*.json` - 随机命名的JSON文件

## 使用方法

```javascript
const { filterEvenNumbersAndSave } = require('./filterEvenNumbers');

// 基本用法
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const filePath = filterEvenNumbersAndSave(numbers);
// 会生成类似 even_numbers_1234567890123_1234.json 的文件
```

## 函数参数

- `array` (number[]): 输入的数字数组
- `outputDir` (string, 可选): 输出目录，默认为当前目录

## 返回值

- 返回生成文件的路径

## 生成的JSON文件包含

- `originalArray`: 原始数组
- `evenNumbers`: 过滤出的偶数数组
- `count`: 偶数的个数