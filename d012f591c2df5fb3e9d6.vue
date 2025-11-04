<template>
  <div>
    <h1>Filtrando Tarefas com Propriedade Computada</h1>
    <div>
      <input 
        v-model="searchText" 
        placeholder="Buscar tarefas..." 
      />
    </div>
    <div>
      <label>
        <input 
          type="checkbox" 
          v-model="completedOnly" 
        /> Mostrar apenas tarefas completadas
      </label>
    </div>
    
    <h2>Tarefas</h2>
    <ul>
      <li 
        v-for="task in filteredTasks" 
        :key="task.id"
        :class="{ completed: task.completed }"
      >
        <span>{{ task.title }}</span> - 
        <small>{{ task.completed ? 'Completa' : 'Pendente' }}</small>
      </li>
    </ul>
  </div>
</template>

<script>
export default {
  name: 'RandomComputedFilter',
  data() {
    return {
      searchText: '',
      completedOnly: false,
      tasks: [
        { id: 1, title: 'Estudar Vue.js', completed: true },
        { id: 2, title: 'Fazer compras', completed: false },
        { id: 3, title: 'Ir ao ginásio', completed: true },
        { id: 4, title: 'Ler livro', completed: false },
        { id: 5, title: 'Enviar relatório', completed: true },
        { id: 6, title: 'Preparar apresentação', completed: false }
      ]
    }
  },
  computed: {
    // Propriedade computada que filtra a lista de tarefas
    filteredTasks() {
      let result = this.tasks;
      
      // Filtrar por texto de busca
      if (this.searchText) {
        result = result.filter(task => 
          task.title.toLowerCase().includes(this.searchText.toLowerCase())
        );
      }
      
      // Filtrar por status de conclusão se a opção estiver selecionada
      if (this.completedOnly) {
        result = result.filter(task => task.completed);
      }
      
      return result;
    }
  }
}
</script>

<style scoped>
.completed {
  text-decoration: line-through;
  color: gray;
}
ul {
  list-style: none;
  padding: 0;
}
li {
  padding: 8px;
  border-bottom: 1px solid #eee;
}
</style>