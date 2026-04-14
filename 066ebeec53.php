<?php

/**
 * Classe de exemplo com propriedades e métodos mágicos em PHP
 */
class MagicClass
{
    private array $properties = [];
    private array $privateData = [];

    /**
     * __construct - Método mágico construtor
     */
    public function __construct(array $data = [])
    {
        echo "Objeto criado!\n";
        foreach ($data as $key => $value) {
            $this->$key = $value;
        }
    }

    /**
     * __destruct - Método mágico destrutor
     */
    public function __destruct()
    {
        echo "Objeto destruído!\n";
    }

    /**
     * __get - Intercepta leitura de propriedades inacessíveis
     */
    public function __get(string $name): mixed
    {
        echo "Lendo propriedade: $name\n";
        return $this->properties[$name] ?? null;
    }

    /**
     * __set - Intercepta escrita de propriedades inacessíveis
     */
    public function __set(string $name, mixed $value): void
    {
        echo "Escrevendo propriedade: $name = $value\n";
        $this->properties[$name] = $value;
    }

    /**
     * __isset - Verifica se propriedade está definida
     */
    public function __isset(string $name): bool
    {
        echo "Verificando se '$name' está definido\n";
        return isset($this->properties[$name]);
    }

    /**
     * __unset - Remove uma propriedade
     */
    public function __unset(string $name): void
    {
        echo "Removendo propriedade: $name\n";
        unset($this->properties[$name]);
    }

    /**
     * __call - Intercepta chamadas a métodos inacessíveis ou inexistentes
     */
    public function __call(string $name, array $arguments): mixed
    {
        echo "Chamando método: $name com argumentos: " . implode(', ', $arguments) . "\n";
        if (isset($this->privateData[$name])) {
            return $this->privateData[$name](...$arguments);
        }
        return null;
    }

    /**
     * __callStatic - Intercepta chamadas a métodos estáticos inexistentes
     */
    public static function __callStatic(string $name, array $arguments): void
    {
        echo "Chamando método estático: $name com argumentos: " . implode(', ', $arguments) . "\n";
    }

    /**
     * __toString - Retorna representação em string do objeto
     */
    public function __toString(): string
    {
        return "MagicClass com propriedades: " . implode(', ', array_keys($this->properties));
    }

    /**
     * __invoke - Permite que o objeto seja chamado como função
     */
    public function __invoke(string $message): void
    {
        echo "Objeto invocado com mensagem: $message\n";
    }

    /**
     * __clone - Executado durante a clonagem do objeto
     */
    public function __clone(): void
    {
        echo "Objeto clonado!\n";
        $this->properties = $this->properties;
    }

    /**
     * __debugInfo - Personaliza saída do var_dump
     */
    public function __debugInfo(): array
    {
        return [
            'propriedades' => $this->properties,
            'total' => count($this->properties)
        ];
    }

    /**
     * __set_state - Usado por var_export
     */
    public static function __set_state(array $array): self
    {
        $obj = new self();
        $obj->properties = $array['properties'] ?? [];
        return $obj;
    }

    /**
     * __serialize - Serializa o objeto
     */
    public function __serialize(): array
    {
        echo "Serializando objeto...\n";
        return ['data' => $this->properties];
    }

    /**
     * __unserialize - Desserializa o objeto
     */
    public function __unserialize(array $data): void
    {
        echo "Desserializando objeto...\n";
        $this->properties = $data['data'] ?? [];
    }
}

// Exemplo de uso
if (php_sapi_name() === 'cli') {
    echo "=== Testando Classe Mágica ===\n\n";

    $obj = new MagicClass(['nome' => 'João']);
    
    $obj->idade = 25;
    $obj->cidade = 'São Paulo';
    
    echo "\n" . $obj->nome . "\n";
    
    echo isset($obj->idade) ? "Idade está definida\n" : "Idade não definida\n";
    
    $obj('Olá Mundo!');
    
    echo "\n" . $obj . "\n";
    
    $clone = clone $obj;
    
    echo "\n";
    var_dump($obj);
    
    MagicClass::metodoEstaticoInexistente('arg1', 'arg2');
    
    echo "\n=== Fim do Teste ===\n";
}
