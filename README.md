# 网络数据获取并保存到随机命名的.dart文件

这个Dart程序演示了如何异步获取网络数据并将其保存到随机命名的.dart文件中。

## 代码说明

`network_data_fetcher.dart` 文件包含了以下功能：

1. `fetchNetworkDataAndSave(String url)` - 主要的异步函数，用于获取网络数据并保存到文件
2. `_generateRandomFileName()` - 生成随机文件名的辅助函数
3. `main()` - 示例用法

## 代码结构

```dart
import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchNetworkDataAndSave(String url) async {
  try {
    print('正在获取网络数据: $url');
    
    // 发起网络请求
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode == 200) {
      // 生成随机文件名
      String randomFileName = _generateRandomFileName();
      String filePath = '/workspace/$randomFileName.dart';
      
      // 保存数据到文件
      File file = File(filePath);
      await file.writeAsString(response.body);
      
      print('数据已保存到: $filePath');
      return filePath;
    } else {
      throw Exception('请求失败: ${response.statusCode}');
    }
  } catch (e) {
    print('错误: $e');
    rethrow;
  }
}

/// 生成随机文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  String randomString = '';
  
  // 生成10位随机字符
  for (int i = 0; i < 10; i++) {
    randomString += chars[random.nextInt(chars.length)];
  }
  
  return 'data_$randomString';
}

/// 示例用法
void main() async {
  // 示例URL，这里使用一个公开的API
  String url = 'https://jsonplaceholder.typicode.com/posts/1';
  
  try {
    String savedFilePath = await fetchNetworkDataAndSave(url);
    print('文件保存成功: $savedFilePath');
  } catch (e) {
    print('操作失败: $e');
  }
}
```

## 使用方法

1. 安装Dart SDK
2. 在项目根目录运行 `dart pub get` 安装依赖
3. 运行程序 `dart network_data_fetcher.dart`

## 依赖

项目依赖于 `http` 包，用于网络请求。

## 功能特点

- 异步网络请求
- 随机文件名生成（使用字母和数字组合）
- 错误处理
- 数据保存到.dart文件