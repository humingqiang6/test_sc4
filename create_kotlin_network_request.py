import requests
import random
import string
import os

def generate_random_filename():
    """生成随机文件名"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"NetworkResponse_{random_string}.kt"

def make_network_request():
    """发起网络请求"""
    try:
        response = requests.get("https://httpbin.org/get", headers={"User-Agent": "Python Script"})
        return response.text
    except Exception as e:
        return f"错误: {str(e)}"

def save_to_kt_file(content):
    """保存内容到随机命名的.kt文件"""
    filename = generate_random_filename()
    filepath = os.path.join("/workspace", filename)
    
    with open(filepath, 'w', encoding='utf-8') as f:
        f.write("// 网络请求结果保存文件\n")
        f.write('val networkResponse = """\n')
        f.write(content)
        f.write('"""')
    
    print(f"内容已保存到: {filepath}")
    return filepath

if __name__ == "__main__":
    print("发起网络请求...")
    result = make_network_request()
    print(f"网络请求结果: {len(result)} 字符")
    
    saved_file = save_to_kt_file(result)
    print(f"成功创建随机命名的.kt文件: {saved_file}")