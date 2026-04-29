#!/bin/sh

INPUT_FILE="../ex03/hh_positions.csv"

head -n 1 "$INPUT_FILE" > header.tmp

tail -n +2 "$INPUT_FILE" | while IFS= read -r line; do # читает каждую строку по очереди в переменную line
    # Извлекаем дату из поля created_at (2-е поле)
    # Используем awk: удаляем кавычки, берём второе поле, вырезаем дату до T (первые 10симв. из формата 2025-12-01T11:30:09+0300)
    date_part=$(echo "$line" | awk -F',' '{gsub(/"/, "", $2); print substr($2, 1, 10)}')

    # Формируем имя файла
    output_file="${date_part}.csv"

    # Если файл ещё не существует — пишем в него заголовок
    if [ ! -f "$output_file" ]; then
        cat header.tmp > "$output_file"
    fi

    # Добавляем текущую строку в соответствующий файл
    echo "$line" >> "$output_file"
done

# Удаляем временный файл с заголовком
rm -f header.tmp
