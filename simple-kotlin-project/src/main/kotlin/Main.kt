package com.example

import kotlinx.coroutines.*
import java.io.BufferedReader
import java.io.InputStreamReader
import java.net.HttpURLConnection
import java.net.URL
import kotlin.random.Random

fun main() = runBlocking {
    // 发起网络请求
    val result = fetchDataFromNetwork()
    println("网络请求结果: $result")
    
    // 保存到随机命名的.kt文件
    saveToFile(result)
}

suspend fun fetchDataFromNetwork(): String = withContext(Dispatchers.IO) {
    try {
        val url = URL("https://httpbin.org/get") // 使用一个测试API
        val connection = url.openConnection() as HttpURLConnection
        connection.requestMethod = "GET"
        connection.setRequestProperty("User-Agent", "Kotlin App")
        
        val responseCode = connection.responseCode
        println("发送GET请求到: ${"$"}{url.toString()}")
        println("响应代码: $responseCode")
        
        val response = StringBuilder()
        val reader = BufferedReader(InputStreamReader(connection.inputStream))
        var line: String?
        
        while (reader.readLine().also { line = it } != null) {
            response.append(line)
        }
        reader.close()
        
        connection.disconnect()
        response.toString()
    } catch (e: Exception) {
        "错误: ${"$"}{e.message}"
    }
}

fun saveToFile(content: String) {
    // 生成随机文件名
    val randomFileName = generateRandomFileName()
    val fileName = "/workspace/$randomFileName.kt"
    
    try {
        val writer = java.io.FileWriter(fileName)
        writer.write("// 网络请求结果保存文件\n")
        writer.write("val networkResponse = \"\"\"\n")
        writer.write(content)
        writer.write("\"\"\"")
        writer.close()
        
        println("内容已保存到: $fileName")
    } catch (e: Exception) {
        println("保存文件时出错: ${"$"}{e.message}")
    }
}

fun generateRandomFileName(): String {
    val chars = "abcdefghijklmnopqrstuvwxyz0123456789"
    val randomString = (1..10).map { chars[Random.nextInt(chars.length)] }.joinToString("")
    return "NetworkResponse_${"$"}randomString"
}