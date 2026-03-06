#!/bin/bash
# Завдання 7: Робота з потоками

echo "Тестуємо стандартний вивід (stdout)..." >&1

echo "Введіть будь-яке слово:"
read input_word # Це stdin

# Спеціально робимо помилку для stderr
ls /folder_that_does_not_exist 2> error.log

if [ $? -ne 0 ]; then
    echo "Виникла помилка (код $?). Її записано у файл error.log" >&2
fi
