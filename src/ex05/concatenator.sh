#!/bin/sh

OUTPUT_FILE="merged.csv"

# Очищаем выходной файл (Создаёт пустой файл, если он существовал — перезаписывает)
> "$OUTPUT_FILE"

# Флаг, чтобы знать, написан ли заголовок
header_written=false

# Перебираем все аргументы-файлы
for file in "$@"; do
    if [ -f "$file" ]; then # Если файл существует — продолжаем обработку
        if ! $header_written; then
            # Пишем заголовок из первого файла
            head -n 1 "$file" > "$OUTPUT_FILE"
            header_written=true
        fi
        # Добавляем все строки, кроме заголовка
        tail -n +2 "$file" >> "$OUTPUT_FILE"
    else
        echo "Файл не найден: $file" >&2
    fi
done

# ЗАПУСК
# ./concatenator.sh *.csv > merged.csv
# или явно:
# ./concatenator.sh 2025-12-*.csv 2026-01-*.csv
# ДЛЯ ТОЧНОГО запуска (если файлы расположены не в хронолог. порядке):
# ./concatenator.sh $(ls -1 *.csv | sort)
