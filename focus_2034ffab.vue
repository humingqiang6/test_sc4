// Vue 自定义指令：用于自动聚焦输入框
// 使用方式：在 input 元素上使用 v-focus 指令

export default {
  // 当绑定元素插入到 DOM 时执行
  mounted(el) {
    // 确保元素是可聚焦的，然后聚焦
    if (el && typeof el.focus === 'function') {
      el.focus()
    }
  },
  
  // Vue 3 也支持 updated 钩子，用于组件更新时重新聚焦（可选）
  updated(el) {
    if (el && typeof el.focus === 'function') {
      el.focus()
    }
  }
}
