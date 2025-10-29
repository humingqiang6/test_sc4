# Kotlin协程网络请求示例

此项目演示了如何使用Kotlin协程发起网络请求，并将结果保存到随机命名的.kt文件中。

## 文件说明

- `network_request_example.kt`: 主要示例文件，包含使用协程模拟网络请求的代码
- `build.gradle.kts`: Gradle构建配置文件
- `gradle.properties`: Gradle属性配置文件

## 功能说明

1. 使用Kotlin协程发起网络请求（在此示例中为模拟请求）
2. 生成随机命名的.kt文件
3. 将网络请求结果保存到该文件中

## 运行方法

要运行此示例，需要先安装Kotlin环境：

```bash
# 安装Java (如果尚未安装)
sudo apt install openjdk-17-jdk

# 安装Kotlin
curl -s https://get.sdkman.io | bash
source "$HOME/.sdkman/bin/sdkman-init.sh"
sdk install kotlin
```

然后运行：

```bash
kotlinc -cp ".:kotlinx-coroutines-core.jar" network_request_example.kt -include-runtime -d network_request_example.jar
java -jar network_request_example.jar
```

或者使用Gradle构建:

```bash
./gradlew run
```

## 代码功能

- `fetchNetworkData()`: 模拟网络请求的函数
- `generateRandomFileName()`: 生成随机文件名的函数
- 主函数使用`runBlocking`启动协程，发起网络请求，并将结果保存到随机命名的.kt文件中