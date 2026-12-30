.PHONY: README.md

README.md:
	printf '# Guessing Game\n\n' > README.md
	printf 'Generated at: %s\n\n' "$$(date '+%Y-%m-%d %H:%M:%S %Z')" >> README.md
	printf 'Lines of code in guessinggame.sh: %s\n' "$$(wc -l < guessinggame.sh | tr -d '[:space:]')" >> README.md
