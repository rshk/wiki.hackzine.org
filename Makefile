all: devbuild

devinstall:
	uv sync

devserve:
	uv run zensical serve -a localhost:8501

devbuild:
	uv run zensical build --clean

prodbuild:
	zensical build --clean
	cp _redirects ./site/

requirements.txt: pyproject.toml uv.lock
	uv export > "$@"
