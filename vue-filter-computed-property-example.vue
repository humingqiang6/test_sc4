<template>
  <div>
    <h2>Lista Original</h2>
    <ul>
      <li v-for="item in items" :key="item.id">{{ item.name }} - {{ item.age }}</li>
    </ul>
    
    <h2>Filtro</h2>
    <input v-model="searchTerm" placeholder="Filtrar por nome..." />
    <label>
      <input type="checkbox" v-model="showOnlyAdults" /> Mostrar apenas adultos (18+)
    </label>
    
    <h2>Lista Filtrada</h2>
    <ul>
      <li v-for="item in filteredItems" :key="item.id">{{ item.name }} - {{ item.age }}</li>
    </ul>
  </div>
</template>

<script>
export default {
  name: 'FilterExample',
  data() {
    return {
      searchTerm: '',
      showOnlyAdults: false,
      items: [
        { id: 1, name: 'Ana', age: 25 },
        { id: 2, name: 'Pedro', age: 17 },
        { id: 3, name: 'Maria', age: 30 },
        { id: 4, name: 'João', age: 16 },
        { id: 5, name: 'Carlos', age: 22 },
        { id: 6, name: 'Fernanda', age: 19 }
      ]
    }
  },
  computed: {
    // Propriedade computada que filtra a lista com base no termo de busca e na opção de mostrar apenas adultos
    filteredItems() {
      let result = this.items;
      
      // Filtrar por nome se houver um termo de busca
      if (this.searchTerm) {
        result = result.filter(item => 
          item.name.toLowerCase().includes(this.searchTerm.toLowerCase())
        );
      }
      
      // Filtrar por idade se a opção de mostrar apenas adultos estiver marcada
      if (this.showOnlyAdults) {
        result = result.filter(item => item.age >= 18);
      }
      
      return result;
    }
  }
}
</script>

<style scoped>
div {
  padding: 20px;
}

h2 {
  margin-top: 20px;
}

ul {
  list-style-type: none;
  padding: 0;
}

li {
  padding: 5px 0;
  border-bottom: 1px solid #eee;
}

input[type="text"] {
  margin-right: 10px;
  padding: 5px;
}

label {
  display: block;
  margin: 10px 0;
}
</style>