<!-- Exemplo de componente Vue com propriedade computada para filtrar uma lista -->
<template>
  <div>
    <h2>Exemplo de Filtro com Propriedade Computada</h2>
    <p>Termo de busca: <input v-model="searchInput" /></p>
    <ul>
      <li v-for="item in filteredList" :key="item.id">
        {{ item.name }} ({{ item.category }})
      </li>
    </ul>
  </div>
</template>

<script>
export default {
  name: 'ComputedFilterExample',
  data() {
    return {
      searchInput: '',
      list: [
        { id: 1, name: 'Produto A', category: 'eletrônicos' },
        { id: 2, name: 'Produto B', category: 'vestuário' },
        { id: 3, name: 'Produto C', category: 'eletrônicos' },
        { id: 4, name: 'Produto D', category: 'alimentos' },
        { id: 5, name: 'Produto E', category: 'vestuário' }
      ]
    }
  },
  computed: {
    // Propriedade computada que filtra a lista com base no termo de busca
    filteredList() {
      if (!this.searchInput) {
        return this.list;
      }
      return this.list.filter(item => 
        item.name.toLowerCase().includes(this.searchInput.toLowerCase()) ||
        item.category.toLowerCase().includes(this.searchInput.toLowerCase())
      );
    }
  }
}
</script>