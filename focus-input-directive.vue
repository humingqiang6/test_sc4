<template>
  <div class="container">
    <h1>Vue Focus Input Directive Example</h1>
    <input 
      v-focus 
      type="text" 
      placeholder="This input will be automatically focused" 
    />
    <br><br>
    <input 
      type="text" 
      placeholder="This input will NOT be focused" 
    />
    <br><br>
    <input 
      v-focus:delay="1000"
      type="text" 
      placeholder="This input will be focused after 1 second delay" 
    />
  </div>
</template>

<script>
export default {
  name: 'FocusInputDirective',
  directives: {
    // Register the focus directive
    focus: {
      // Called when the bound element is inserted into the DOM
      mounted(el, binding) {
        if (binding.arg === 'delay') {
          // If delay argument is provided, focus after the specified time
          setTimeout(() => {
            el.focus();
          }, binding.value || 0);
        } else {
          // Otherwise, focus immediately
          el.focus();
        }
      }
    }
  }
}
</script>

<style scoped>
.container {
  padding: 20px;
  font-family: Arial, sans-serif;
}

input {
  padding: 10px;
  font-size: 16px;
  border: 2px solid #ccc;
  border-radius: 4px;
}

input:focus {
  border-color: #007bff;
  outline: none;
  box-shadow: 0 0 5px rgba(0, 123, 255, 0.5);
}
</style>