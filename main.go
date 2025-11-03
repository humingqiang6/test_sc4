package main

import (
	"fmt"
	"math/rand"
	"os"
	"time"
)

func worker(id int, jobs <-chan int, results chan<- string) {
	for job := range jobs {
		// Simula algum trabalho
		time.Sleep(time.Millisecond * time.Duration(rand.Intn(1000)))
		result := fmt.Sprintf("Worker %d processou o job %d", id, job)
		results <- result
	}
}

func main() {
	rand.Seed(time.Now().UnixNano())
	
	// Cria canais
	jobs := make(chan int, 100)
	results := make(chan string, 100)

	// Inicia 3 workers
	for w := 1; w <= 3; w++ {
		go worker(w, jobs, results)
	}

	// Envia jobs
	go func() {
		for i := 1; i <= 10; i++ {
			jobs <- i
		}
		close(jobs)
	}()

	// Coleta resultados
	var output string
	for a := 1; a <= 10; a++ {
		result := <-results
		output += result + "\n"
	}

	// Gera nome aleatório para o arquivo
	rand.Seed(time.Now().UnixNano())
	filename := fmt.Sprintf("resultado_%d.txt", rand.Intn(10000))

	// Salva no arquivo
	err := os.WriteFile(filename, []byte(output), 0644)
	if err != nil {
		fmt.Printf("Erro ao escrever arquivo: %v\n", err)
		return
	}

	fmt.Printf("Resultados salvos no arquivo: %s\n", filename)
	fmt.Println("Conteúdo do arquivo:")
	fmt.Println(output)
}