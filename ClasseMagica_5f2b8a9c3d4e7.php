<?php

class ClasseMagica
{
    private $propriedades = [];

    // Método mágico chamado quando a classe é instanciada
    public function __construct()
    {
        echo "Instância criada!\n";
    }

    // Método mágico para definir valores de propriedades inexistentes
    public function __set($nome, $valor)
    {
        echo "Definindo a propriedade '$nome' com o valor '$valor'\n";
        $this->propriedades[$nome] = $valor;
    }

    // Método mágico para obter valores de propriedades inexistentes
    public function __get($nome)
    {
        echo "Tentando acessar a propriedade '$nome'\n";
        if (array_key_exists($nome, $this->propriedades)) {
            return $this->propriedades[$nome];
        }
        return null;
    }

    // Método mágico para verificar se uma propriedade existe
    public function __isset($nome)
    {
        echo "Verificando se a propriedade '$nome' está definida\n";
        return isset($this->propriedades[$nome]);
    }

    // Método mágico para limpar uma propriedade
    public function __unset($nome)
    {
        echo "Limpando a propriedade '$nome'\n";
        unset($this->propriedades[$nome]);
    }

    // Método mágico chamado quando o objeto é convertido para string
    public function __toString()
    {
        return "Este é um objeto da classe ClasseMagica com " . count($this->propriedades) . " propriedade(s)";
    }

    // Método mágico chamado quando o objeto é chamado como uma função
    public function __invoke($parametro = null)
    {
        echo "O objeto foi chamado como uma função";
        if ($parametro) {
            echo " com parâmetro: $parametro";
        }
        echo "\n";
    }

    // Método mágico chamado antes de serializar o objeto
    public function __sleep()
    {
        echo "Preparando para serializar o objeto\n";
        return array_keys($this->propriedades);
    }

    // Método mágico chamado após desserializar o objeto
    public function __wakeup()
    {
        echo "Objeto desserializado\n";
        if (!isset($this->propriedades)) {
            $this->propriedades = [];
        }
    }

    // Método mágico chamado ao clonar o objeto
    public function __clone()
    {
        echo "Objeto sendo clonado\n";
        $this->propriedades = unserialize(serialize($this->propriedades));
    }

    // Método mágico para chamar métodos inexistentes
    public function __call($nome, $argumentos)
    {
        echo "Tentando chamar o método '$nome' com argumentos: " . implode(', ', $argumentos) . "\n";
    }

    // Método mágico estático para chamar métodos estáticos inexistentes
    public static function __callStatic($nome, $argumentos)
    {
        echo "Tentando chamar o método estático '$nome' com argumentos: " . implode(', ', $argumentos) . "\n";
    }
}

// Exemplo de uso
$objeto = new ClasseMagica();

$objeto->nome = "Exemplo";
$objeto->idade = 30;

echo $objeto->nome . "\n";
echo $objeto->idade . "\n";

var_dump(isset($objeto->nome));
unset($objeto->idade);
var_dump(isset($objeto->idade));

echo $objeto . "\n";

$objeto("teste");

$objeto->metodoInexistente("arg1", "arg2");

ClasseMagica::__callStatic("metodoEstaticoInexistente", ["arg1", "arg2"]);

$serializado = serialize($objeto);
$novoObjeto = unserialize($serializado);

$clonado = clone $objeto;