import kotlinx.coroutines.*
import java.net.http.HttpClient
import java.net.http.HttpRequest
import java.net.URI
import java.time.Duration

fun main() = runBlocking {
    // 创建一个随机文件名
    val randomFileName = "network_request_${(10000..99999).random()}.kt"
    println("发起网络请求...")
    
    try {
        // 使用Kotlin协程发起网络请求
        val result = async {
            performNetworkRequest()
        }
        
        // 等待结果
        val response = result.await()
        println("网络请求响应: $response")
        
        // 将代码保存到随机命名的.kt文件中
        saveCodeToFile(randomFileName)
        
    } catch (e: Exception) {
        println("发生错误: ${e.message}")
    }
}

suspend fun performNetworkRequest(): String = withContext(Dispatchers.IO) {
    delay(1000) // 模拟网络延迟
    "{ \"status\": \"success\", \"message\": \"模拟网络请求完成\" }" // 模拟网络响应
}

fun saveCodeToFile(fileName: String) {
    val codeContent = """
        import kotlinx.coroutines.*
        import java.net.http.HttpClient
        import java.net.http.HttpRequest
        import java.net.URI
        import java.time.Duration

        fun main() = runBlocking {
            println("这是一个使用Kotlin协程的网络请求示例")
            
            try {
                val result = async {
                    val client = HttpClient.newHttpClient()
                    val request = HttpRequest.newBuilder()
                        .uri(URI("https://httpbin.org/get"))
                        .timeout(Duration.ofSeconds(10))
                        .header("Accept", "application/json")
                        .GET()
                        .build()
                    
                    val response = client.send(request, java.net.http.HttpResponse.BodyHandlers.ofString())
                    response.body()
                }
                
                val response = result.await()
                println("响应长度: \${response.length} 字符")
                
            } catch (e: Exception) {
                println("发生错误: \${e.message}")
            }
        }
    """.trimIndent()
    
    // 保存到文件
    java.io.File(fileName).writeText(codeContent, Charsets.UTF_8)
    println("代码已保存到文件: $fileName")
}