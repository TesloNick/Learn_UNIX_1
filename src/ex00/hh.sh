#!/bin/sh

curl "https://api.hh.ru/vacancies?text=name:\"data%20scientist\"&per_page=20&page=0" | jq '.' > hh.json

echo "Данные сохранены в hh.json"
