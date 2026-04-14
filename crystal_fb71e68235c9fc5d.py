from collections import deque
from typing import Any, Optional


class Crystal:
    """Класс для управления очередью."""

    def __init__(self) -> None:
        """Инициализирует пустую очередь."""
        self._queue: deque = deque()

    def enqueue(self, item: Any) -> None:
        """Добавляет элемент в конец очереди.

        :param item: Элемент для добавления в очередь.
        """
        self._queue.append(item)

    def dequeue(self) -> Optional[Any]:
        """Удаляет и возвращает элемент из начала очереди.

        :return: Элемент из начала очереди, или None, если очередь пуста.
        """
        if self.is_empty():
            return None
        return self._queue.popleft()

    def peek(self) -> Optional[Any]:
        """Возвращает элемент из начала очереди без удаления.

        :return: Элемент из начала очереди, или None, если очередь пуста.
        """
        if self.is_empty():
            return None
        return self._queue[0]

    def is_empty(self) -> bool:
        """Проверяет, пуста ли очередь.

        :return: True, если очередь пуста, иначе False.
        """
        return len(self._queue) == 0

    def size(self) -> int:
        """Возвращает количество элементов в очереди.

        :return: Количество элементов в очереди.
        """
        return len(self._queue)

    def __len__(self) -> int:
        """Возвращает количество элементов в очереди (для функции len())."""
        return self.size()

    def __str__(self) -> str:
        """Возвращает строковое представление очереди."""
        return f"Crystal({list(self._queue)})"

    def __repr__(self) -> str:
        """Возвращает официальное строковое представление очереди."""
        return self.__str__()
