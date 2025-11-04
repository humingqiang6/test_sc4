<template>
  <div>
    <h1>Datos Cargados</h1>
    <ul>
      <li v-for="item in items" :key="item.id">
        {{ item.name }}
      </li>
    </ul>
    <p v-if="loading">Cargando...</p>
    <p v-if="error">Error: {{ error }}</p>
  </div>
</template>

<script>
export default {
  name: 'MyComponent',
  data() {
    return {
      items: [],
      loading: true,
      error: null
    }
  },
  async created() {
    try {
      // Simulación de carga de datos
      const response = await fetch('https://jsonplaceholder.typicode.com/users');
      this.items = await response.json();
    } catch (err) {
      this.error = err.message;
    } finally {
      this.loading = false;
    }
  }
}
</script>

<style scoped>
div {
  padding: 20px;
}
h1 {
  color: #333;
}
ul {
  list-style-type: none;
  padding: 0;
}
li {
  padding: 8px;
  margin: 4px 0;
  background-color: #f0f0f0;
  border-radius: 4px;
}
p {
  color: red;
  font-weight: bold;
}
</style>