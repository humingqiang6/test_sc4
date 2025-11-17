<!-- 自定义指令：自动聚焦输入框 -->
<template>
  <div>
    <h2>Vue 自定义聚焦指令示例</h2>
    <input 
      type="text" 
      v-focus 
      placeholder="这个输入框会自动获得焦点" 
    />
    <br><br>
    <input 
      type="text" 
      placeholder="这个输入框不会自动获得焦点" 
    />
  </div>
</template>

<script>
export default {
  name: 'FocusInputDirective',
  directives: {
    // 自定义聚焦指令
    focus: {
      mounted(el) {
        // 在元素挂载后自动聚焦
        el.focus();
      },
      // 更新时也可以重新聚焦（可选）
      updated(el) {
        // 如果需要在更新时也聚焦，可以在这里添加逻辑
      }
    }
  }
}
</script>

<style scoped>
input {
  padding: 8px 12px;
  margin: 5px;
  border: 2px solid #ccc;
  border-radius: 4px;
  font-size: 16px;
}

input:focus {
  border-color: #409eff;
  outline: none;
  box-shadow: 0 0 5px rgba(64, 158, 255, 0.5);
}
</style>