all: README.md

README.md: guessinggame.sh
	@echo "# Guessing Game Project" > README.md
	@echo "" >> README.md
	@echo "**Make run date and time:** $$(date)" >> README.md
	@echo "" >> README.md
	@echo "**Number of lines of code in guessinggame.sh:** $$(wc -l < guessinggame.sh | tr -d ' ')" >> README.md

clean:
	rm -f README.md
