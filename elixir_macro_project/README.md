# Elixir宏示例：编译时信息收集器

这个项目展示了一个Elixir宏，它在编译时收集信息并将其保存到随机命名的.ex文件中。

## 功能说明

`CompileTimeInfo` 模块包含一个宏 `print_compile_time_info/0`，它执行以下操作：

1. 在编译时收集模块信息
2. 打印收集到的信息到控制台
3. 将信息保存到随机命名的.ex文件中

## 代码说明

- 使用 `__CALLER__` 获取编译时上下文信息
- 使用时间戳和随机数生成唯一的文件名
- 收集的信息包括模块名、文件路径、行号、函数名、时间戳、节点信息、Elixir版本和操作系统信息

## 文件说明

- `macro_example.ex` - 包含宏定义和使用示例的主文件
- 编译时会生成随机命名的 `compile_info_*.ex` 文件，包含编译时信息

## 使用方法

如果系统安装了Elixir，可以使用以下命令运行：

```bash
cd /workspace/elixir_macro_project
elixir macro_example.ex
```

宏将在编译时自动执行，并生成包含编译时信息的文件。