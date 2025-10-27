import io.ktor.client.*
import io.ktor.client.engine.cio.*
import io.ktor.client.plugins.contentnegotiation.*
import io.ktor.client.request.*
import io.ktor.client.statement.*
import io.ktor.serialization.kotlinx.json.*
import kotlinx.coroutines.*
import java.io.File
import java.util.*

suspend fun fetchNetworkData(): String {
    val client = HttpClient(CIO) {
        install(ContentNegotiation) {
            json()
        }
        engine {
            requestTimeout = 5000 // 5秒超时
        }
    }

    return try {
        println("正在发起网络请求...")
        val response: HttpResponse = client.get("https://httpbin.org/json") // 使用一个公共API来演示
        val responseBody = response.bodyAsText()
        println("网络请求成功!")
        responseBody
    } catch (e: Exception) {
        println("网络请求失败: ${'$'}{e.message}")
        // 返回一个默认响应
        """
        {
          "error": "${'$'}{e.message}",
          "fallback": "This is a fallback response"
        }
        """.trimIndent()
    } finally {
        client.close()
    }
}

fun generateRandomFileName(): String {
    val random = Random()
    val sb = StringBuilder()
    repeat(8) {
        sb.append(('a'..'z').random())
    }
    return "${sb}.kt"
}

// 将网络响应转换为Kotlin代码格式
fun formatResponseAsKotlinCode(response: String): String {
    return """
        // 从网络获取的响应数据
        fun getApiResponse(): String {
            return \"\"\"${response}\"\"\".trimIndent()
        }
        
        fun main() {
            println("API Response:")
            println(getApiResponse())
            println("Current time: ${'$'}{System.currentTimeMillis()}")
        }
        
        // 数据处理类
        class DataProcessor {
            suspend fun process() {
                println("Processing data...")
                delay(500)
                println("Data processed!")
            }
        }
    """.trimIndent()
}

fun main() = runBlocking {
    println("开始执行网络请求...")
    
    // 发起网络请求
    val response = withTimeout(10000) { // 10秒超时
        fetchNetworkData()
    }
    
    // 将响应格式化为Kotlin代码
    val kotlinCode = formatResponseAsKotlinCode(response)
    
    // 生成随机文件名
    val randomFileName = generateRandomFileName()
    println("生成的随机文件名: ${'$'}randomFileName")
    
    // 将响应内容保存到随机命名的.kt文件中
    val file = File(randomFileName)
    file.writeText(kotlinCode)
    
    println("内容已保存到文件: ${'$'}{file.absolutePath}")
    println("文件内容:")
    println("-".repeat(40))
    println(kotlinCode)
    println("-".repeat(40))
}