SHELL := cmd.exe

PYTHON := .venv\Scripts\python.exe

.PHONY: venv freeze install test build clean

# Создание виртуального окружения
venv:
	python -m venv .venv

# Сохранение зависимостей
freeze:
	$(PYTHON) -m pip freeze > requirements.txt

# Установка зависимостей
install:
	$(PYTHON) -m pip install -r requirements.txt

# Запуск тестов
test:
	$(PYTHON) -m pip install -e .
	$(PYTHON) -m pytest -q

# Сборка пакета
build:
	$(PYTHON) -m build

# Очистка проекта
clean:
	if exist build rmdir /S /Q build
	if exist dist rmdir /S /Q dist
	if exist src\math_utils.egg-info rmdir /S /Q src\math_utils.egg-info
	if exist .venv rmdir /S /Q .venv