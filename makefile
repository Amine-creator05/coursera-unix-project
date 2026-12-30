.PHONY: README.md

README.md:
	printf '# Guessing Game\n\n' > README.md
	printf 'Date and time make was run: %s\n\n' "$$(date '+%Y-%m-%d %H:%M:%S %Z')" >> README.md
	printf 'Lines of code in guessinggame.sh: %s\n' "$$(wc -l < guessinggame.sh | tr -d '[:space:]')" >> README.md
