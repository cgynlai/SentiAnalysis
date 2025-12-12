# Create virtual environment
venv:
	python3.11 -m venv my_env

# activate virtual environment
activate:
	. my_env/bin/activate

# Activate venv and install dependencies
install: venv
	. venv/bin/activate && pip install -r requirements.txt

# Freeze dependencies into requirements.txt
freeze:
	. venv/bin/activate && pip freeze > requirements.txt

# Run the application (example)
run:
	. venv/bin/activate && python app.py

# Run tests (if you have tests/)
test:
	. venv/bin/activate && pytest -q

# Clean Python cache files
clean:
	find . -type d -name "__pycache__" -exec rm -r {} +