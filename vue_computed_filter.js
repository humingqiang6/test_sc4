// Exemplo de propriedade computada em Vue para filtrar uma lista e salvar em arquivo com nome aleatório

// Exemplo usando Vue 3 Composition API
import { ref, computed } from 'vue';

// Função para gerar nome de arquivo aleatório
function generateRandomFileName(extension = 'txt') {
  const randomString = Math.random().toString(36).substring(2, 15) + Math.random().toString(36).substring(2, 15);
  return `${randomString}.${extension}`;
}

// Exemplo de componente Vue
function createVueComponent() {
  // Dados reativos
  const items = ref([
    { id: 1, name: 'Produto A', category: 'eletronicos', price: 100 },
    { id: 2, name: 'Produto B', category: 'livros', price: 50 },
    { id: 3, name: 'Produto C', category: 'eletronicos', price: 200 },
    { id: 4, name: 'Produto D', category: 'roupas', price: 30 },
    { id: 5, name: 'Produto E', category: 'livros', price: 75 }
  ]);
  
  // Filtro ativo (exemplo: filtrar por categoria)
  const filterCategory = ref('eletronicos');
  
  // Propriedade computada para filtrar a lista
  const filteredItems = computed(() => {
    if (!filterCategory.value) {
      return items.value;
    }
    return items.value.filter(item => 
      item.category.toLowerCase().includes(filterCategory.value.toLowerCase())
    );
  });
  
  // Função para salvar a lista filtrada em um arquivo com nome aleatório
  const saveFilteredItemsToFile = () => {
    const fileName = generateRandomFileName('json');
    const dataStr = JSON.stringify(filteredItems.value, null, 2);
    const dataUri = 'data:application/json;charset=utf-8,'+ encodeURIComponent(dataStr);
    
    const exportFileDefaultName = fileName;
    
    const linkElement = document.createElement('a');
    linkElement.setAttribute('href', dataUri);
    linkElement.setAttribute('download', exportFileDefaultName);
    linkElement.click();
    
    console.log(`Lista filtrada salva no arquivo: ${fileName}`);
    return fileName;
  };
  
  return {
    items,
    filterCategory,
    filteredItems,
    saveFilteredItemsToFile
  };
}

// Exemplo alternativo usando Vue 2 Options API
const Vue2Example = {
  data() {
    return {
      items: [
        { id: 1, name: 'Produto A', category: 'eletronicos', price: 100 },
        { id: 2, name: 'Produto B', category: 'livros', price: 50 },
        { id: 3, name: 'Produto C', category: 'eletronicos', price: 200 },
        { id: 4, name: 'Produto D', category: 'roupas', price: 30 },
        { id: 5, name: 'Produto E', category: 'livros', price: 75 }
      ],
      filterCategory: 'eletronicos'
    };
  },
  computed: {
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
    generateRandomFileName(extension = 'txt') {
      const randomString = Math.random().toString(36).substring(2, 15) + Math.random().toString(36).substring(2, 15);
      return `${randomString}.${extension}`;
    },
    
    saveFilteredItemsToFile() {
      const fileName = this.generateRandomFileName('json');
      const dataStr = JSON.stringify(this.filteredItems, null, 2);
      const dataUri = 'data:application/json;charset=utf-8,'+ encodeURIComponent(dataStr);
      
      const linkElement = document.createElement('a');
      linkElement.setAttribute('href', dataUri);
      linkElement.setAttribute('download', fileName);
      linkElement.click();
      
      console.log(`Lista filtrada salva no arquivo: ${fileName}`);
      return fileName;
    }
  }
};

// Exportar ambos os exemplos
export { createVueComponent, Vue2Example };