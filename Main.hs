module Main where

import System.Random
import Data.List (intercalate)

-- Función de orden superior que aplica una función a una lista y guarda el resultado en un archivo con nombre aleatorio
applyAndSaveRandomly :: (Show a, Show b) => (a -> b) -> [a] -> IO ()
applyAndSaveRandomly func xs = do
    -- Generar un nombre de archivo aleatorio
    randomName <- generateRandomName
    let fileName = "output_" ++ randomName ++ ".txt"
    
    -- Aplicar la función a la lista
    let result = map func xs
    
    -- Guardar el resultado en el archivo
    writeFile fileName (intercalate ", " (map show result))
    putStrLn $ "Resultado guardado en: " ++ fileName

-- Genera un nombre aleatorio de 10 caracteres
generateRandomName :: IO String
generateRandomName = do
    gen <- getStdGen
    let (randomValues, newGen) = splitRandoms gen
    let randomString = take 10 $ map (\n -> ['a'..'z'] !! (n `mod` 26)) randomValues
    setStdGen newGen
    return randomString
  where
    splitRandoms g = let (values, g') = mapAccumL (\gen _ -> randomR (0, 25) gen) g [1..]
                     in (values, g')

-- Ejemplo de uso
main :: IO ()
main = do
    putStrLn "Aplicando la función doble a la lista [1, 2, 3, 4, 5]"
    applyAndSaveRandomly (*2) [1, 2, 3, 4, 5]
    
    putStrLn "Aplicando la función de elevar al cuadrado a la lista [1, 2, 3, 4, 5]"
    applyAndSaveRandomly (^2) [1, 2, 3, 4, 5]