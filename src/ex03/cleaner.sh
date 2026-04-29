#!/bin/sh

input_file="../ex02/hh_sorted.csv"
output_file="hh_positions.csv"

# Создаём временный файл для обработки
temp_file="/tmp/hh_positions_temp.csv"

head -n 1 "$input_file" > "$temp_file"

tail -n +2 "$input_file" | while IFS= read -r line; do
    # Обнуляем IFS, чтобы строка считалась полностью корректно
    # -r — не интерпретировать обратные слеши (\) как спецсимволы

    # Извлекаем поле "name" (3-е поле в CSV)
    name=$(echo "$line" | cut -d',' -f3 | tr -d '"')

    # Проверяем наличие Junior/Middle/Senior, name в "", чтобы строка передалась целиком (Например Junior Data Scientist)
    # grep - поиск по шаблону '\b(Junior|Middle|Senior)\b', то есть любое из 3х слов
    # -q Тихий режим, не выводит найденное, а только возвращает код успеха/ошибки
    # Без -E - > grep  воспримет | и () как обычные символы, а не как операторы
    if echo "$name" | grep -qE '\b(Junior|Middle|Senior)\b'; then
        # Оставляем только Junior/Middle/Senior (включая комбинации через /)
        cleaned_name=$(echo "$name" | \
            # -o -> выводить только совпавшие части
            grep -oE '\b(Junior|Middle|Senior)\b' | \
            tr '\n' '/' | \
            sed 's/\/$//')  # tr -> заменяет перевод строки на /; sed -> убираем последний /
    else
        # Если ни одного из слов нет — ставим "-"
        cleaned_name="-"
    fi

    # Формируем новую строку: заменяем поле "name" на cleaned_name
    new_line=$(echo "$line" | awk -F',' -v name="\"$cleaned_name\"" '
        BEGIN { OFS="," }
        { $3 = name; print }
    ')

    # Добавляем обработанную строку в временный файл
    echo "$new_line" >> "$temp_file"
done

# Перезаписываем исходный файл результатом
mv "$temp_file" "$output_file"
