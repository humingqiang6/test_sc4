# Exemplo de concorrência com processos em Elixir
# Este código demonstra diferentes formas de criar e gerenciar processos concorrentes

defmodule ConcorrenciaExemplo do
  # Função que será executada em um processo separado
  def worker(nome, delay \\ 1000) do
    receive do
      {:ping, sender} ->
        IO.puts("#{nome} recebeu ping de #{inspect(sender)}")
        send(sender, {:pong, nome})
        worker(nome, delay)
      :trabalhar ->
        IO.puts("#{nome} está trabalhando...")
        :timer.sleep(delay)
        IO.puts("#{nome} terminou de trabalhar")
        worker(nome, delay)
      :parar ->
        IO.puts("#{nome} está parando")
        :ok
    end
  end

  # Função para calcular algo de forma concorrente
  def calcular_quadrado(numero, pid) do
    resultado = numero * numero
    send(pid, {:resultado, self(), resultado})
  end

  # Função para demonstrar spawn e envio de mensagens
  def exemplo_spawn do
    IO.puts("=== Exemplo de spawn ===")
    
    # Criando um processo
    pid = spawn(__MODULE__, :worker, ["Worker1", 500])
    
    # Enviando mensagem para o processo
    send(pid, {:ping, self()})
    
    # Recebendo resposta
    receive do
      {:pong, nome} -> IO.puts("Recebido pong de #{nome}")
    after
      2000 -> IO.puts("Nenhuma resposta recebida")
    end
    
    # Enviando mensagem para o processo parar
    send(pid, :parar)
  end

  # Função para demonstrar múltiplos processos trabalhando concorrentemente
  def exemplo_multiplos_processos do
    IO.puts("\n=== Exemplo de múltiplos processos ===")
    
    # Lista de números para calcular o quadrado
    numeros = [1, 2, 3, 4, 5]
    
    # Iniciando um processo para cada número
    _pids = for numero <- numeros do
      spawn(__MODULE__, :calcular_quadrado, [numero, self()])
    end
    
    # Recebendo resultados
    resultados = for _ <- numeros do
      receive do
        {:resultado, pid, valor} -> 
          IO.puts("Processo #{inspect(pid)} calculou #{valor}")
          valor
      after
        3000 -> :timeout
      end
    end
    
    IO.inspect(resultados, label: "Resultados")
  end

  # Função para demonstrar Task (abstração de processo mais alto nível)
  def exemplo_tasks do
    IO.puts("\n=== Exemplo de Tasks ===")
    
    # Criando tasks para executar operações concorrentes
    task1 = Task.async(fn -> 
      :timer.sleep(1000)
      "Resultado da task 1"
    end)
    
    task2 = Task.async(fn -> 
      :timer.sleep(500)
      "Resultado da task 2"
    end)
    
    task3 = Task.async(fn -> 
      :timer.sleep(1500)
      "Resultado da task 3"
    end)
    
    # Coletando resultados
    [result1, result2, result3] = [
      Task.await(task1),
      Task.await(task2),
      Task.await(task3)
    ]
    
    IO.puts("Task 1: #{result1}")
    IO.puts("Task 2: #{result2}")
    IO.puts("Task 3: #{result3}")
  end

  # Função para demonstrar GenServer (padrão para criar processos com estado)
  def exemplo_genserver do
    IO.puts("\n=== Exemplo de GenServer ===")
    
    # Criando um contador simples como GenServer
    {:ok, contador} = GenServer.start_link(__MODULE__, 0)
    
    # Incrementando o contador
    GenServer.cast(contador, :incrementar)
    GenServer.cast(contador, :incrementar)
    GenServer.cast(contador, :incrementar)
    
    # Obtendo o valor atual
    valor = GenServer.call(contador, :obter_valor)
    IO.puts("Valor do contador: #{valor}")
    
    # Parando o servidor
    GenServer.stop(contador)
  end

  # Callbacks para o GenServer
  def init(valor_inicial), do: {:ok, valor_inicial}

  def handle_call(:obter_valor, _from, valor) do
    {:reply, valor, valor}
  end

  def handle_cast(:incrementar, valor) do
    {:noreply, valor + 1}
  end
end

# Executando os exemplos
IO.puts("Iniciando exemplos de concorrência em Elixir\n")

ConcorrenciaExemplo.exemplo_spawn()
ConcorrenciaExemplo.exemplo_multiplos_processos()
ConcorrenciaExemplo.exemplo_tasks()
ConcorrenciaExemplo.exemplo_genserver()

IO.puts("\nTodos os exemplos foram executados!")