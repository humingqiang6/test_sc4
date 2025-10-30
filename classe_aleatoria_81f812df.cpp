#include <iostream>
#include <string>

// Classe base
class Veiculo {
protected:
    std::string marca;
    std::string modelo;
    int ano;

public:
    // Construtor da classe base
    Veiculo(std::string m, std::string mod, int a) : marca(m), modelo(mod), ano(a) {}

    // Método virtual para demonstrar polimorfismo
    virtual void exibirDetalhes() {
        std::cout << "Veículo: " << marca << " " << modelo << " (" << ano << ")" << std::endl;
    }

    // Método para obter ano
    int getAno() const {
        return ano;
    }

    // Destrutor virtual
    virtual ~Veiculo() {
        std::cout << "Destrutor de Veiculo chamado" << std::endl;
    }
};

// Classe derivada
class Carro : public Veiculo {
private:
    int numeroPortas;

public:
    // Construtor da classe derivada
    Carro(std::string m, std::string mod, int a, int portas) 
        : Veiculo(m, mod, a), numeroPortas(portas) {}

    // Sobrescrita do método da classe base
    void exibirDetalhes() override {
        std::cout << "Carro: " << marca << " " << modelo << " (" << ano << "), " 
                  << numeroPortas << " portas" << std::endl;
    }

    // Método específico da classe derivada
    void abrirPortaMalas() {
        std::cout << "Porta-malas aberto!" << std::endl;
    }

    // Destrutor da classe derivada
    ~Carro() {
        std::cout << "Destrutor de Carro chamado" << std::endl;
    }
};

// Classe derivada adicional para demonstração
class Moto : public Veiculo {
private:
    bool temSidecar;

public:
    // Construtor da classe derivada
    Moto(std::string m, std::string mod, int a, bool sidecar = false) 
        : Veiculo(m, mod, a), temSidecar(sidecar) {}

    // Sobrescrita do método da classe base
    void exibirDetalhes() override {
        std::cout << "Moto: " << marca << " " << modelo << " (" << ano << ")";
        if (temSidecar) {
            std::cout << " com sidecar";
        }
        std::cout << std::endl;
    }

    // Método específico da classe derivada
    void empinar() {
        std::cout << "Moto empinando!" << std::endl;
    }

    // Destrutor da classe derivada
    ~Moto() {
        std::cout << "Destrutor de Moto chamado" << std::endl;
    }
};

int main() {
    // Criando objetos das classes
    Veiculo* v1 = new Carro("Fiat", "Uno", 2020, 4);
    Veiculo* v2 = new Moto("Honda", "CB500", 2021);
    Veiculo* v3 = new Moto("Harley-Davidson", "Street 750", 2019, true);
    
    // Demonstração de polimorfismo
    v1->exibirDetalhes();
    v2->exibirDetalhes();
    v3->exibirDetalhes();
    
    // Demonstração de uso específico de classes derivadas
    Carro* c1 = dynamic_cast<Carro*>(v1);
    if (c1) {
        c1->abrirPortaMalas();
    }
    
    Moto* m1 = dynamic_cast<Moto*>(v2);
    if (m1) {
        m1->empinar();
    }
    
    // Liberação de memória
    delete v1;
    delete v2;
    delete v3;
    
    return 0;
}