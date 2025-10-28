defmodule CompileTimeInfo do
  @moduledoc """
  定义一个Elixir宏来打印编译时信息，并将其保存到随机命名的.ex文件中。
  """

  defmacro print_compile_time_info do
    # 获取当前时间戳作为随机部分
    timestamp = System.system_time(:second)
    random_suffix = :rand.uniform(10000)
    filename = "compile_info_#{timestamp}_#{random_suffix}.ex"

    # 收集编译时信息
    compile_info = %{
      module: __CALLER__.module,
      file: __CALLER__.file,
      line: __CALLER__.line,
      function: __CALLER__.function,
      timestamp: timestamp,
      node: Node.self(),
      elixir_version: System.version(),
      os_info: :os.type()
    }

    # 打印信息到控制台
    IO.puts("编译时信息:")
    IO.inspect(compile_info)

    # 将信息保存到随机命名的文件中
    File.write(filename, inspect(compile_info))

    # 返回一个简单的值，因为宏需要返回有效的Elixir表达式
    quote do
      unquote("编译时信息已保存到 #{filename}")
    end
  end
end

# 使用示例
defmodule TestModule do
  import CompileTimeInfo

  def test_function do
    result = print_compile_time_info()
    IO.puts(result)
    :ok
  end
end