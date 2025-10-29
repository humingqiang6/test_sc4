# Создаем скрипт R для построения диаграммы рассеяния

# Генерируем случайные данные
set.seed(42)  # Для воспроизводимости результатов
n <- 100
x <- rnorm(n)
y <- 2 * x + rnorm(n, sd = 0.5)  # y зависит от x с небольшим шумом

# Создаем диаграмму рассеяния
plot(x, y, 
     main = "Диаграмма рассеяния", 
     xlab = "X", 
     ylab = "Y",
     pch = 19,  # Сплошные точки
     col = "blue")

# Добавляем линию регрессии
abline(lm(y ~ x), col = "red", lwd = 2)

# Генерируем случайное имя файла
random_name <- paste0("scatter_plot_", sample(10000:99999, 1), ".png")

# Сохраняем график в файл
png(filename = random_name, width = 800, height = 600)
plot(x, y, 
     main = "Диаграмма рассеяния", 
     xlab = "X", 
     ylab = "Y",
     pch = 19,
     col = "blue")
abline(lm(y ~ x), col = "red", lwd = 2)
dev.off()

cat("График сохранен в файл:", random_name, "\n")