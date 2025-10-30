<template>
  <div class="app">
    <h1>Filtrar e Salvar Lista</h1>
    
    <div class="controls">
      <label for="filter">Filtrar por categoria:</label>
      <input 
        type="text" 
        id="filter" 
        v-model="filterCategory" 
        placeholder="Digite a categoria..."
      />
    </div>
    
    <div class="stats">
      <p>Total de itens: {{ items.length }}</p>
      <p>Itens filtrados: {{ filteredItems.length }}</p>
    </div>
    
    <div class="list-container">
      <h2>Lista Original</h2>
      <ul>
        <li v-for="item in items" :key="item.id">
          {{ item.name }} - {{ item.category }} - R$ {{ item.price }}
        </li>
      </ul>
    </div>
    
    <div class="list-container">
      <h2>Lista Filtrada</h2>
      <ul>
        <li v-for="item in filteredItems" :key="item.id">
          {{ item.name }} - {{ item.category }} - R$ {{ item.price }}
        </li>
      </ul>
    </div>
    
    <button @click="saveFilteredItemsToFile" class="save-button">
      Salvar Lista Filtrada (Nome Aleatório)
    </button>
  </div>
</template>

<script>
// Função para gerar nome de arquivo aleatório
function generateRandomFileName(extension = 'json') {
  const randomString = Math.random().toString(36).substring(2, 15) + Math.random().toString(36).substring(2, 15);
  return `${randomString}.${extension}`;
}

export default {
  name: 'FilteredListSaver',
  data() {
    return {
      items: [
        { id: 1, name: 'Smartphone', category: 'eletronicos', price: 1200 },
        { id: 2, name: 'Livro de Vue', category: 'livros', price: 80 },
        { id: 3, name: 'Notebook', category: 'eletronicos', price: 3500 },
        { id: 4, name: 'Camiseta', category: 'roupas', price: 45 },
        { id: 5, name: 'Fone de Ouvido', category: 'eletronicos', price: 300 },
        { id: 6, name: 'Calça Jeans', category: 'roupas', price: 120 },
        { id: 7, name: 'Romance', category: 'livros', price: 35 }
      ],
      filterCategory: ''
    };
  },
  computed: {
    // Propriedade computada para filtrar a lista
    filteredItems() {
      if (!this.filterCategory) {
        return this.items;
      }
      return this.items.filter(item => 
        item.category.toLowerCase().includes(this.filterCategory.toLowerCase())
      );
    }
  },
  methods: {
    // Função para salvar a lista filtrada em um arquivo com nome aleatório
    saveFilteredItemsToFile() {
      const fileName = generateRandomFileName('json');
      const dataStr = JSON.stringify(this.filteredItems, null, 2);
      const dataUri = 'data:application/json;charset=utf-8,'+ encodeURIComponent(dataStr);
      
      const linkElement = document.createElement('a');
      linkElement.setAttribute('href', dataUri);
      linkElement.setAttribute('download', fileName);
      linkElement.click();
      
      console.log(`Lista filtrada salva no arquivo: ${fileName}`);
      alert(`Lista filtrada salva no arquivo: ${fileName}`);
    }
  }
};
</script>

<style>
.app {
  max-width: 800px;
  margin: 0 auto;
  padding: 20px;
  font-family: Arial, sans-serif;
}

.controls {
  margin-bottom: 20px;
}

.controls label {
  display: block;
  margin-bottom: 5px;
  font-weight: bold;
}

.controls input {
  width: 100%;
  padding: 8px;
  border: 1px solid #ccc;
  border-radius: 4px;
  box-sizing: border-box;
}

.stats {
  background-color: #f5f5f5;
  padding: 10px;
  border-radius: 4px;
  margin-bottom: 20px;
}

.list-container {
  margin-bottom: 30px;
}

.list-container h2 {
  margin-top: 0;
  border-bottom: 2px solid #eee;
  padding-bottom: 5px;
}

.list-container ul {
  list-style-type: none;
  padding: 0;
}

.list-container li {
  padding: 8px;
  border-bottom: 1px solid #eee;
}

.save-button {
  background-color: #4CAF50;
  color: white;
  padding: 12px 20px;
  border: none;
  border-radius: 4px;
  cursor: pointer;
  font-size: 16px;
}

.save-button:hover {
  background-color: #45a049;
}
</style>