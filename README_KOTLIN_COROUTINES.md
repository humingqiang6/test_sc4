# Kotlin协程网络请求示例

## 项目说明

本项目演示了如何使用Kotlin协程发起网络请求，并将响应数据保存到随机命名的.kt文件中。

## 核心功能

1. 使用Kotlin协程发起网络请求
2. 生成随机文件名
3. 将网络响应保存到.kt文件
4. 使用超时控制避免长时间等待

## 代码说明

### 1. 网络请求函数

```kotlin
suspend fun makeNetworkRequest(): String {
    println("发起网络请求...")
    delay(1000) // 模拟网络延迟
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
```

### 2. 随机文件名生成

```kotlin
fun generateRandomFileName(): String {
    val random = Random()
    val sb = StringBuilder()
    repeat(8) {
        sb.append(('a'..'z').random())
    }
    return "${sb}.kt"
}
```

### 3. 主函数 - 使用协程

```kotlin
fun main() = runBlocking {
    println("开始执行网络请求...")
    
    // 发起网络请求
    val response = withTimeoutOrNull(5000) { // 5秒超时
        makeNetworkRequest()
    }
    
    if (response == null) {
        println("请求超时")
        return@runBlocking
    }
    
    // 将响应格式化为Kotlin代码
    val kotlinCode = formatResponseAsKotlinCode(response)
    
    // 生成随机文件名并保存
    val randomFileName = generateRandomFileName()
    val file = File(randomFileName)
    file.writeText(kotlinCode)
    
    println("内容已保存到文件: ${'$'}{file.absolutePath}")
}
```

## 真实网络请求示例

对于真实的网络请求，你可以使用Ktor客户端：

```kotlin
import io.ktor.client.*
import io.ktor.client.engine.cio.*
import io.ktor.client.request.*
import io.ktor.client.statement.*

suspend fun fetchNetworkData(): String {
    val client = HttpClient(CIO) {
        engine {
            requestTimeout = 5000
        }
    }

    return try {
        val response = client.get("https://httpbin.org/json")
        response.bodyAsText()
    } catch (e: Exception) {
        "Error: ${'$'}{e.message}"
    } finally {
        client.close()
    }
}
```

## 并发处理

Kotlin协程还支持并发处理多个网络请求：

```kotlin
val deferredResponse = async { makeNetworkRequest() }
val asyncResponseFuture = makeNetworkRequestAsync()

val result1 = deferredResponse.await()
val result2 = asyncResponseFuture.get()
```

## 编译和运行

要编译和运行此项目，你需要：

1. 安装Kotlin
2. 添加协程依赖
3. 编译并运行

```bash
kotlinc -cp /path/to/kotlinx-coroutines-core.jar network_request_demo.kt -include-runtime -d network_request_demo.jar
kotlin -cp network_request_demo.jar:/path/to/kotlinx-coroutines-core.jar MainKt
```

## 生成的文件

运行程序后，将在当前目录生成一个随机命名的.kt文件，例如：
- `abcd1234.kt`
- `xyz98765.kt`

这些文件包含了从网络请求获取的数据，并格式化为Kotlin代码。