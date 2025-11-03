<template>
  <div>
    <h2>Vue Focus Input Directive Demo</h2>
    <input v-focus type="text" placeholder="This input will be focused automatically" />
    <br><br>
    <input type="text" placeholder="This input won't be focused automatically" />
  </div>
</template>

<script>
export default {
  name: 'FocusInputDemo',
  directives: {
    // Register the focus directive
    focus: {
      // When the bound element is inserted into the DOM...
      mounted(el) {
        // Focus the element
        el.focus();
      }
    }
  }
}
</script>

<style scoped>
input {
  padding: 8px;
  margin: 5px;
  border: 1px solid #ccc;
  border-radius: 4px;
}
</style>