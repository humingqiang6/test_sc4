import kotlinx.coroutines.*
import java.io.File
import java.util.*
import java.net.URL
import java.util.concurrent.CompletableFuture

// 模拟网络请求的函数
suspend fun makeNetworkRequest(): String {
    println("发起网络请求...")
    delay(1000) // 模拟网络延迟
    
    // 这里模拟从网络获取的数据
    return """
        {
          "message": "Hello from network!",
          "timestamp": "${'$'}{System.currentTimeMillis()}",
          "data": {
            "userId": 123,
            "status": "success",
            "items": ["item1", "item2", "item3"]
          }
        }
    """.trimIndent()
}

// 另一种网络请求方式：使用CompletableFuture（非挂起函数）
fun makeNetworkRequestAsync(): CompletableFuture<String> {
    return CompletableFuture.supplyAsync {
        Thread.sleep(1000) // 模拟网络延迟
        """
        {
          "message": "Hello from async network request!",
          "timestamp": "${'$'}{System.currentTimeMillis()}",
          "data": {
            "userId": 456,
            "status": "completed",
            "items": ["async_item1", "async_item2"]
          }
        }
        """.trimIndent()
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
    
    // 方式1: 使用协程发起网络请求
    val response = withTimeoutOrNull(5000) { // 5秒超时
        makeNetworkRequest()
    }
    
    if (response == null) {
        println("请求超时")
        return@runBlocking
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
    
    // 验证文件是否创建成功
    if (file.exists()) {
        println("文件创建成功！")
        println("当前目录下的.kt文件:")
        File(".").listFiles { _, name -> name.endsWith(".kt") }?.forEach { 
            println("- ${it.name}") 
        }
    } else {
        println("文件创建失败！")
    }
    
    // 演示并发网络请求
    println("\n演示并发网络请求...")
    val deferredResponse = async { makeNetworkRequest() }
    val asyncResponseFuture = makeNetworkRequestAsync()
    
    val result1 = deferredResponse.await()
    val result2 = asyncResponseFuture.get() // 阻塞等待结果
    
    println("并发请求结果1: ${result1.take(50)}...")
    println("并发请求结果2: ${result2.take(50)}...")
}