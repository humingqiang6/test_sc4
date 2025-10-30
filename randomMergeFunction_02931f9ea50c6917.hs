-- Функция для объединения двух списков
mergeLists :: [a] -> [a] -> [a]
mergeLists xs ys = xs ++ ys

-- Пример использования
main :: IO ()
main = do
    let list1 = [1, 2, 3]
        list2 = [4, 5, 6]
        result = mergeLists list1 list2
    print result
    -- Также можно использовать с другими типами
    let str1 = "Hello"
        str2 = "World"
        strResult = mergeLists str1 str2
    print strResult