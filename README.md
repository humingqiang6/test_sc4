# Elixir 编译时宏示例

此项目演示了一个Elixir宏，它在编译时打印信息并将其保存到随机命名的.ex文件中。

## 文件说明

- `compiler_macro.ex`: 包含定义的宏
- `test_macro.exs`: 测试宏的用法
- `*.ex`: 随机命名的文件，包含编译时信息

## 宏的功能

`CompilerMacro.print_and_save/1` 宏在编译时执行以下操作：

1. 打印传入的消息
2. 生成一个随机的文件名
3. 将消息和时间戳保存到新创建的.ex文件中
4. 打印确认信息

## 运行结果

运行 `elixir test_macro.exs` 会生成类似以下的输出：
```
编译时信息: "Hello, this is a compile-time message!"
已将编译信息保存到文件: 3775ac4de32109927853.ex
编译时信息: "Testing the macro with a different message!"
已将编译信息保存到文件: 89d7a30598259ceb04ba.ex
模块已编译，宏已执行。
```

同时会创建包含编译信息的随机命名文件：
```
Compiled at: 2025-10-29 13:43:08.539085Z
Message: "Hello, this is a compile-time message!"
```

## 代码解释

Elixir宏允许在编译时执行代码，这使得我们可以在模块编译时生成信息、修改代码结构等。在这个示例中，我们在编译时捕获信息并将其保存到文件中，这可以用于调试、日志记录或其他编译时元数据生成任务。