#!/usr/bin/env groovy

// Define some variables for string interpolation
def name = "Groovy"
def version = "2.4.21"
def feature = "string interpolation"
def randomNumber = Math.abs(new Random().nextInt())

// Using string interpolation with GString
def interpolatedString = "Welcome to ${name} version ${version}! This script demonstrates ${feature} and will be saved to a file named random_${randomNumber}.txt"

// Generate a random filename
def filename = "random_${randomNumber}.txt"

// Write the interpolated string to the file
new File(filename).write(interpolatedString)

println "String interpolation result: ${interpolatedString}"
println "Saved to file: ${filename}"