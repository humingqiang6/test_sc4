<template>
  <div>
    <h1>Exemplo de Propriedade Computada para Filtrar Lista</h1>
    <div>
      <label>Filtrar por preço máximo: </label>
      <input 
        type="number" 
        v-model.number="maxPrice" 
        placeholder="Preço máximo" 
      />
    </div>
    <div>
      <label>
        <input 
          type="checkbox" 
          v-model="inStockOnly" 
        /> Mostrar apenas itens em estoque
      </label>
    </div>
    
    <h2>Produtos</h2>
    <div v-for="product in filteredProducts" :key="product.id" class="product-item">
      <h3>{{ product.name }}</h3>
      <p>Preço: R$ {{ product.price }}</p>
      <p>Status: {{ product.inStock ? 'Em estoque' : 'Fora de estoque' }}</p>
    </div>
  </div>
</template>

<script>
export default {
  name: 'RandomFilterComputed',
  data() {
    return {
      maxPrice: 100,
      inStockOnly: false,
      products: [
        { id: 1, name: 'Notebook', price: 2500, inStock: true },
        { id: 2, name: 'Mouse', price: 25, inStock: true },
        { id: 3, name: 'Teclado', price: 80, inStock: false },
        { id: 4, name: 'Monitor', price: 600, inStock: true },
        { id: 5, name: 'Webcam', price: 120, inStock: true },
        { id: 6, name: 'Fone de ouvido', price: 300, inStock: false }
      ]
    }
  },
  computed: {
    // Propriedade computada que filtra a lista de produtos
    filteredProducts() {
      return this.products.filter(product => {
        // Filtra por preço máximo
        const priceMatch = product.price <= this.maxPrice;
        
        // Filtra por disponibilidade em estoque se a opção estiver selecionada
        const stockMatch = this.inStockOnly ? product.inStock : true;
        
        return priceMatch && stockMatch;
      });
    }
  }
}
</script>

<style>
.product-item {
  border: 1px solid #ccc;
  margin: 10px;
  padding: 10px;
  border-radius: 4px;
}
</style>