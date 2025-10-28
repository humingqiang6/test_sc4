import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 异步获取网络数据并保存到随机命名的.dart文件中的函数
/// 
/// [url] - 要获取数据的网络地址
/// [directory] - 保存文件的目录，默认为当前目录
Future<String> fetchAndSaveNetworkData(String url, {String directory = '.'}) async {
  try {
    // 导入http包需要在pubspec.yaml中添加依赖
    // 这里使用Dart内置的HttpClient
    final client = HttpClient();
    final request = await client.getUrl(Uri.parse(url));
    final response = await request.close();
    
    if (response.statusCode != 200) {
      throw Exception('HTTP请求失败，状态码: ${response.statusCode}');
    }
    
    final responseBody = await response.transform(utf8.decoder).join();
    client.close();
    
    // 生成随机文件名
    final random = Random();
    final randomFileName = 'data_${random.nextInt(1000000)}.dart';
    final filePath = '$directory/$randomFileName';
    
    // 将数据写入文件
    final file = File(filePath);
    await file.writeAsString(responseBody);
    
    print('数据已成功保存到: $filePath');
    return filePath;
  } catch (e) {
    print('获取或保存数据时出错: $e');
    rethrow;
  }
}

/// 使用http包的替代实现（需要添加http依赖）
/// 
/// 要使用此函数，请在pubspec.yaml中添加:
/// dependencies:
///   http: ^0.13.5
/// 
/// 然后取消注释以下代码:
/*
import 'package:http/http.dart' as http;

Future<String> fetchAndSaveNetworkDataWithHttp(String url, {String directory = '.'}) async {
  try {
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode != 200) {
      throw Exception('HTTP请求失败，状态码: ${response.statusCode}');
    }
    
    // 生成随机文件名
    final random = Random();
    final randomFileName = 'data_${random.nextInt(1000000)}.dart';
    final filePath = '$directory/$randomFileName';
    
    // 将数据写入文件
    final file = File(filePath);
    await file.writeAsString(response.body);
    
    print('数据已成功保存到: $filePath');
    return filePath;
  } catch (e) {
    print('获取或保存数据时出错: $e');
    rethrow;
  }
}
*/

void main() async {
  // 示例用法
  // 注意：实际使用时请替换为有效的URL
  try {
    // 示例1：获取JSONPlaceholder的用户数据
    String savedFilePath = await fetchAndSaveNetworkData(
      'https://jsonplaceholder.typicode.com/users',
      directory: '/workspace'
    );
    print('文件保存路径: $savedFilePath');
    
    // 示例2：获取GitHub API数据
    await fetchAndSaveNetworkData(
      'https://api.github.com/users/octocat',
      directory: '/workspace'
    );
  } catch (e) {
    print('执行过程中发生错误: $e');
  }
}