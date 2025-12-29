# Makefile for LaTeX Resume - Professional Version

# Primary target: compile PDF
pdf:
	pdflatex -interaction=nonstopmode main.tex
	pdflatex -interaction=nonstopmode main.tex  # Run twice for hyperref
	@echo "✅ PDF compiled successfully"

# Clean auxiliary files
clean:
	rm -f *.aux *.log *.out *.toc *.fls *.fdb_latexmk
	rm -f *.bbl *.blg *.run.xml *.synctex.gz
	@echo "🧹 Cleaned temporary files"

# Open PDF (Linux)
open:
	@if [ -f "main.pdf" ]; then \
	    xdg-open main.pdf 2>/dev/null || \
	    evince main.pdf 2>/dev/null || \
	    echo "📄 PDF ready: main.pdf (open manually)"; \
	else \
	    echo "⚠️  No PDF found. Run 'make pdf' first."; \
	fi

# One command: clean, compile, open
all: clean pdf open

# Convert to other formats (requires pandoc)
word:
	@if command -v pandoc >/dev/null 2>&1; then \
	    pandoc main.tex -o resume.docx; \
	    echo "✅ DOCX created: resume.docx"; \
	else \
	    echo "❌ pandoc not installed. Install with: sudo apt install pandoc"; \
	fi

odt:
	@if command -v pandoc >/dev/null 2>&1; then \
	    pandoc main.tex -o resume.odt; \
	    echo "✅ ODT created: resume.odt"; \
	else \
	    echo "❌ pandoc not installed."; \
	fi

# Help message
help:
	@echo "Available commands:"
	@echo "  make pdf    - Compile LaTeX to PDF"
	@echo "  make clean  - Remove temporary files"
	@echo "  make open   - Open the PDF file"
	@echo "  make all    - Clean + PDF + Open (recommended)"
	@echo "  make word   - Convert to DOCX (requires pandoc)"
	@echo "  make odt    - Convert to ODT (requires pandoc)"
	@echo "  make help   - Show this message"

# Format conversion targets
docx:
	@echo "Creating DOCX (Word) version..."
	@if command -v pandoc >/dev/null 2>&1; then \
		./convert_to_word.sh; \
	else \
		echo "❌ pandoc not installed. Run: sudo apt install pandoc"; \
	fi

odt:
	@echo "Creating ODT (OpenDocument) version..."
	@if command -v pandoc >/dev/null 2>&1; then \
		pandoc main.tex -o resume.odt 2>/dev/null && \
		echo "✅ Created resume.odt" || \
		echo "⚠️  ODT created with possible formatting issues"; \
	else \
		echo "❌ pandoc not installed."; \
	fi

# Convert all formats
allformats: pdf docx odt 
	@echo "✅ All formats created"
	@ls -la *.pdf *.docx *.odt *.txt 2>/dev/null | awk '{print $$9}'
