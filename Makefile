.PHONY: all clean

all: README.md

README.md: guessinggame.sh
	@echo "# Guessing Game" > README.md
	@echo "" >> README.md
	@echo "This project asks the user to guess the number of files in the current directory." >> README.md
	@echo "" >> README.md
	@echo "## Run date and time" >> README.md
	@date >> README.md
	@echo "" >> README.md
	@echo "## Lines of code in guessinggame.sh" >> README.md
	@wc -l < guessinggame.sh >> README.md

clean:
	@rm -f README.md
