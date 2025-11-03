#!/usr/bin/env groovy

// Exemplo de closures em Groovy para manipular coleções

// Definindo algumas coleções de exemplo
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def names = ["Alice", "Bob", "Charlie", "Diana", "Eve"]

println "Coleção original de números: ${numbers}"
println "Coleção original de nomes: ${names}"

// Closure para filtrar números pares
def evenFilter = { it % 2 == 0 }
def evenNumbers = numbers.findAll(evenFilter)
println "Números pares: ${evenNumbers}"

// Closure para mapear nomes para seus tamanhos
def lengthMapper = { it.length() }
def nameLengths = names.collect(lengthMapper)
println "Tamanho dos nomes: ${nameLengths}"

// Closure para somar todos os números
def sumClosure = { a, b -> a + b }
def total = numbers.inject(0, sumClosure)
println "Soma total dos números: ${total}"

// Closure para dobrar cada número
def doubleClosure = { it * 2 }
def doubledNumbers = numbers.collect(doubleClosure)
println "Números dobrados: ${doubledNumbers}"

// Closure para encontrar nomes com mais de 4 caracteres
def longNameFilter = { it.length() > 4 }
def longNames = names.findAll(longNameFilter)
println "Nomes com mais de 4 caracteres: ${longNames}"

// Demonstração de closure com it implícito
def squaredNumbers = numbers.collect { it * it }
println "Quadrado dos números: ${squaredNumbers}"

// Exemplo de closure que acumula strings
def concatenatedNames = names.inject("") { accumulator, current -> 
    accumulator + (accumulator ? ", " : "") + current 
}
println "Nomes concatenados: ${concatenatedNames}"