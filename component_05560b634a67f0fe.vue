<template>
  <div>
    <h2>Datos Cargados</h2>
    <div v-if="loading">Cargando...</div>
    <div v-else>
      <ul>
        <li v-for="item in data" :key="item.id">{{ item.name }}</li>
      </ul>
    </div>
  </div>
</template>

<script>
export default {
  name: 'MyDataComponent',
  data() {
    return {
      data: [],
      loading: true
    }
  },
  async created() {
    // Simular carga de datos en el gancho created
    try {
      // Simulamos una llamada asincrónica para obtener datos
      await new Promise(resolve => setTimeout(resolve, 1000)); // Simula un retraso de red
      
      // Datos simulados
      this.data = [
        { id: 1, name: 'Elemento 1' },
        { id: 2, name: 'Elemento 2' },
        { id: 3, name: 'Elemento 3' }
      ];
    } catch (error) {
      console.error('Error al cargar los datos:', error);
    } finally {
      this.loading = false;
    }
  }
}
</script>

<style scoped>
h2 {
  color: #42b883;
}
ul {
  list-style-type: none;
  padding: 0;
}
li {
  padding: 5px 0;
  border-bottom: 1px solid #eee;
}
</style>