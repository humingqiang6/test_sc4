import datetime
import inspect
import os
import random
import string
import sys
from typing import Dict, Any


def generate_random_filename(suffix: str = ".ex") -> str:
    """生成随机文件名"""
    random_part = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"compile_info_{random_part}{suffix}"


def print_compile_time_info(module_name: str = None) -> Dict[str, Any]:
    """
    模拟Elixir宏，打印编译时信息并保存到随机命名的.ex文件中
    """
    # 获取当前运行时信息（模拟编译时信息）
    frame = inspect.currentframe().f_back
    filename = frame.f_code.co_filename if frame else __file__
    line_number = frame.f_lineno if frame else inspect.currentframe().f_lineno - 13
    function_name = frame.f_code.co_name if frame else "unknown"
    
    compile_info = {
        "module": module_name or __name__,
        "file": filename,
        "line": line_number,
        "function": function_name,
        "timestamp": datetime.datetime.utcnow(),
        "python_version": sys.version,
        "node": os.uname().nodename if hasattr(os, 'uname') else "unknown"
    }

    # 打印编译时信息到控制台
    print("编译时信息:")
    print(f"  模块: {compile_info['module']}")
    print(f"  文件: {compile_info['file']}")
    print(f"  行号: {compile_info['line']}")
    print(f"  函数: {compile_info['function']}")
    print(f"  时间戳: {compile_info['timestamp']}")
    print(f"  Python版本: {compile_info['python_version']}")
    print(f"  节点: {compile_info['node']}")

    # 生成随机文件名
    random_filename = generate_random_filename(".ex")

    # 将信息保存到随机命名的.ex文件中
    file_content = f'''# 编译时信息
# 生成时间: {compile_info["timestamp"]}
# 源文件: {compile_info["file"]}
# 模块: {compile_info["module"]}
# 行号: {compile_info["line"]}
# 函数: {compile_info["function"]}
# 节点: {compile_info["node"]}

defmodule CompileInfo do
  def get_info do
    %{{  
      module: {repr(compile_info["module"])},
      file: "{compile_info["file"]}",
      line: {compile_info["line"]},
      function: {repr(compile_info["function"])},
      timestamp: ~U[{compile_info["timestamp"].isoformat()}Z],
      node: {repr(compile_info["node"])}
    }}
  end
end
'''

    with open(random_filename, 'w', encoding='utf-8') as f:
        f.write(file_content)
    
    print(f"编译时信息已保存到文件: {random_filename}")

    return compile_info


# 模拟使用宏
class ExampleModule:
    def __init__(self):
        # 模拟宏调用
        self.compile_info = print_compile_time_info(self.__class__.__name__)

    def hello(self):
        return f"Hello from {self.__class__.__name__}"


if __name__ == "__main__":
    # 创建示例模块实例，触发"宏"执行
    example_module = ExampleModule()
    print(f"结果: {example_module.hello()}")
    
    # 列出当前目录中生成的随机命名文件
    print("\n当前目录中的随机命名的.ex文件:")
    for file in os.listdir('.'):
        if file.startswith('compile_info_') and file.endswith('.ex'):
            print(f"  - {file}")