import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url, {String? directory}) async {
  try {
    print('正在从 $url 获取数据...');
    
    // 发起网络请求
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode != 200) {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
    
    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    
    // 确定保存目录
    String saveDirectory = directory ?? Directory.current.path;
    String filePath = '$saveDirectory/$randomFileName';
    
    // 将数据写入文件
    File file = File(filePath);
    await file.writeAsString(response.body);
    
    print('数据已保存到: $filePath');
    return filePath;
  } catch (e) {
    print('错误: $e');
    rethrow;
  }
}

/// 生成随机的.dart文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  
  // 生成8位随机字符作为文件名
  String randomString = List.generate(8, (index) => chars[random.nextInt(chars.length)]).join();
  
  return '${randomString}.dart';
}

/// 示例使用
void main() async {
  // 示例：获取一个公开API的数据
  try {
    // 这里使用JSONPlaceholder作为示例API
    String url = 'https://jsonplaceholder.typicode.com/posts/1';
    String savedFilePath = await fetchAndSaveNetworkData(url);
    print('成功保存文件: $savedFilePath');
  } catch (e) {
    print('执行失败: $e');
  }
}