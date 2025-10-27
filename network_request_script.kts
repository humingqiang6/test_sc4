#!/usr/bin/env kotlin

import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 模拟网络请求的函数
suspend fun makeNetworkRequest(): String {
    println("发起网络请求...")
    delay(1000) // 模拟网络延迟
    return """
        // 这是从网络获取的数据
        fun main() {
            println("Hello from network response!")
            println("Current time: ${'$'}{System.currentTimeMillis()}")
        }
        
        // 模拟的业务逻辑
        class DataProcessor {
            suspend fun process() {
                println("Processing data...")
                delay(500)
                println("Data processed!")
            }
        }
    """.trimIndent()
}

fun generateRandomFileName(): String {
    val random = Random()
    val sb = StringBuilder()
    repeat(8) {
        sb.append(('a'..'z').random())
    }
    return "${sb}.kt"
}

fun main() = runBlocking {
    println("开始执行网络请求...")
    
    // 发起网络请求
    val response = withTimeout(5000) { // 5秒超时
        try {
            makeNetworkRequest()
        } catch (e: TimeoutCancellationException) {
            println("请求超时")
            return@runBlocking
        } catch (e: Exception) {
            println("请求失败: ${'$'}{e.message}")
            return@runBlocking
        }
    }
    
    // 生成随机文件名
    val randomFileName = generateRandomFileName()
    println("生成的随机文件名: ${'$'}randomFileName")
    
    // 将响应内容保存到随机命名的.kt文件中
    val file = File(randomFileName)
    file.writeText(response)
    
    println("内容已保存到文件: ${'$'}{file.absolutePath}")
    println("文件内容:")
    println("-".repeat(40))
    println(response)
    println("-".repeat(40))
}

main()