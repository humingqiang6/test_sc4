# Класс Crystal для управления очередью
class Crystal
  # Внутренний класс для элемента очереди
  class Node
    property value : T
    property next : Node?

    def initialize(@value : T, @next : Node? = nil)
    end
  end

  # Свойства очереди
  @head : Node?
  @tail : Node?
  @size : Int32

  # Инициализация пустой очереди
  def initialize
    @head = nil
    @tail = nil
    @size = 0
  end

  # Добавление элемента в конец очереди (enqueue)
  def enqueue(value : T) : Nil
    new_node = Node(T).new(value)
    
    if @tail.nil?
      # Очередь пуста
      @head = new_node
      @tail = new_node
    else
      # Добавляем в конец
      @tail.as(Node).next = new_node
      @tail = new_node
    end
    
    @size += 1
  end

  # Извлечение элемента из начала очереди (dequeue)
  def dequeue : T?
    return nil if @head.nil?
    
    value = @head.as(Node(T)).value
    @head = @head.as(Node(T)).next
    
    if @head.nil?
      # Очередь стала пустой
      @tail = nil
    end
    
    @size -= 1
    value
  end

  # Просмотр первого элемента без извлечения
  def peek : T?
    @head&.value
  end

  # Проверка на пустоту
  def empty? : Bool
    @size == 0
  end

  # Размер очереди
  def size : Int32
    @size
  end

  # Очистка очереди
  def clear : Nil
    @head = nil
    @tail = nil
    @size = 0
  end

  # Преобразование в массив (для отладки)
  def to_a : Array(T)
    result = [] of T
    current = @head
    while !current.nil?
      result << current.as(Node(T)).value
      current = current.as(Node(T)).next
    end
    result
  end

  # Строковое представление
  def to_s : String
    "CrystalQueue[#{@size}]: #{to_a.inspect}"
  end
end

# Пример использования
if __FILE__ == $0
  queue = Crystal(Int32).new
  
  puts "Добавляем элементы: 1, 2, 3"
  queue.enqueue(1)
  queue.enqueue(2)
  queue.enqueue(3)
  puts queue.to_s
  
  puts "\nИзвлекаем элемент: #{queue.dequeue}"
  puts queue.to_s
  
  puts "\nПервый элемент (peek): #{queue.peek}"
  
  puts "\nОчищаем очередь"
  queue.clear
  puts "Пустая ли очередь? #{queue.empty?}"
end
