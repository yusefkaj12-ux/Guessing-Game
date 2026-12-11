README.md: guessinggame.sh Makefile
	@echo "# Guessing Game" > README.md
	@echo "" >> README.md
	@echo "A Bash program that asks the user to guess how many regular files are in the current directory." >> README.md
	@echo "" >> README.md
	@echo "## Project details" >> README.md
	@echo "- **Date and time generated:** $$(date '+%Y-%m-%d %H:%M:%S %Z')" >> README.md
	@echo "- **Lines in guessinggame.sh:** $$(wc -l < guessinggame.sh | tr -d ' ')" >> README.md
	@echo "" >> README.md
	@echo "## Run the program" >> README.md
	@echo '```bash' >> README.md
	@echo "bash guessinggame.sh" >> README.md
	@echo '```' >> README.md

.PHONY: all clean
all: README.md

clean:
	rm -f README.md
