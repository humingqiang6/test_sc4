import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 模拟网络请求的函数
suspend fun fetchNetworkData(): String {
    delay(1000) // 模拟网络延迟
    return """
        {
            "status": "success",
            "data": "Sample network response data",
            "timestamp": "${System.currentTimeMillis()}"
        }
    """.trimIndent()
}

// 生成随机文件名
fun generateRandomFileName(): String {
    val random = Random()
    val chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    val fileName = StringBuilder()
    
    for (i in 0 until 10) {
        fileName.append(chars[random.nextInt(chars.length)])
    }
    
    return "$fileName.kt"
}

// 主函数
fun main() = runBlocking {
    try {
        println("发起网络请求...")
        
        // 使用协程发起网络请求
        val networkData = withTimeout(5000) { // 设置5秒超时
            fetchNetworkData()
        }
        
        println("网络请求成功，数据: $networkData")
        
        // 生成随机文件名
        val randomFileName = generateRandomFileName()
        println("生成的随机文件名: $randomFileName")
        
        // 将数据保存到随机命名的.kt文件中
        val file = File(randomFileName)
        file.writeText("""
            // 通过协程网络请求生成的文件
            // 创建时间: ${Date()}
            
            fun getNetworkData(): String {
                return \"\"\"$networkData\"\"\"
            }
            
            fun main() {
                println("从文件中获取的网络数据:")
                println(getNetworkData())
            }
        """.trimIndent())
        
        println("数据已保存到文件: $randomFileName")
        println("文件内容:")
        println(file.readText())
        
    } catch (e: TimeoutCancellationException) {
        println("网络请求超时: ${e.message}")
    } catch (e: Exception) {
        println("发生错误: ${e.message}")
        e.printStackTrace()
    }
}